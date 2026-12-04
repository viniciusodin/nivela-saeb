"""
Nivela SAEB - API (FastAPI)
============================
Endpoints para:
  - iniciar um teste (cria registro em Testes, retorna 1ª questão)
  - responder uma questão (aplica lógica adaptativa, retorna próxima
    questão OU o resultado final, já na escala real do SAEB)

Pré-requisitos:
  pip install fastapi uvicorn pyodbc --break-system-packages

Rodar localmente:
  uvicorn main:app --reload

Ajuste a CONNECTION_STRING abaixo conforme seu SQL Server Express.

------------------------------------------------------------------
Mudanças nesta versão (revisão da lógica adaptativa):
------------------------------------------------------------------
1. FIX: buscar_questao_por_nivel gerava "q.id NOT IN (NULL)" quando
   ja_respondidas vinha vazia (primeira questão do teste). Em SQL,
   "x NOT IN (NULL)" é sempre UNKNOWN -> zero linhas retornadas.
   Agora o filtro só é incluído quando há IDs para excluir.

2. FIX: unificado o nome da matéria em "LinguaPortuguesa" / "Matematica"
   em todos os lugares (Habilidades, Questoes, NiveisProficiencia,
   IniciarTesteRequest). Antes, NiveisProficiencia usava
   "LinguaPortuguesa" enquanto Habilidades usava "Portugues" - a busca
   da escala na finalização do teste sempre falhava.
   -> Rode a migração fix_materia_naming.sql antes de subir esta versão.

3. NOVO: nível inicial, mínimo e máximo deixam de ser constantes
   globais (NIVEL_INICIAL=3, NIVEL_MIN=0, NIVEL_MAX=9) e passam a
   ser calculados dinamicamente por (etapa, matéria) a partir do que
   está cadastrado em NiveisProficiencia - já que cada escala tem um
   teto diferente (ex: 5EF Matemática vai até o nível 10, 9EF
   Português só até 8). O nível inicial é o ponto médio entre o
   nível 1 (primeira habilidade real da escala) e o nível máximo
   daquela etapa/matéria - o nível 0 ("requer atenção especial") fica
   reservado como piso, alcançável só se o aluno errar muito.
"""

from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel
from typing import Optional, Union
import pyodbc
import random
import re

from logica_adaptativa import EstadoTeste, Resposta, calcular_pontuacao_final

# ------------------------------------------------------------
# Conexão com o SQL Server local (SQLEXPRESS, autenticação Windows)
# ------------------------------------------------------------
CONNECTION_STRING = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost\\SQLEXPRESS;"
    "DATABASE=NivelaSAEB;"
    "Trusted_Connection=yes;"
)

def get_conn():
    return pyodbc.connect(CONNECTION_STRING)


app = FastAPI(title="Nivela SAEB API")

# Libera acesso do frontend React (ajuste a origem em produção)
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000", "http://localhost:5173"],
    allow_methods=["*"],
    allow_headers=["*"],
)

MAX_QUESTOES = 12


# ------------------------------------------------------------
# Modelos de entrada/saída
# ------------------------------------------------------------
class IniciarTesteRequest(BaseModel):
    aluno_id: int
    materia: str   # 'LinguaPortuguesa' | 'Matematica'
    serie: str     # '2EF' | '5EF' | '9EF' | '3EM'


class ResponderRequest(BaseModel):
    teste_id: int
    questao_id: int
    resposta_dada: str  # 'A' | 'B' | 'C' | 'D'


class QuestaoResponse(BaseModel):
    questao_id: int
    enunciado: str
    alternativa_a: str
    alternativa_b: str
    alternativa_c: str
    alternativa_d: str


class IniciarTesteResponse(BaseModel):
    teste_id: int
    questao: QuestaoResponse


class ResultadoFinal(BaseModel):
    finalizado: bool = True
    pontuacao_final: float
    nivel_estimado: float
    descricao_nivel: str


class NivelEscalaResponse(BaseModel):
    nivel: int
    pontuacao_min: float
    pontuacao_max: Optional[float]
    descricao: str


class ResultadoDetalhadoResponse(BaseModel):
    """
    Payload consumido pelo GraficoResultadoTeste.jsx. Traz a pontuação
    final já calculada (teste precisa estar finalizado) junto com a
    escala completa de níveis daquela etapa/matéria, para o frontend
    desenhar a barra sem precisar de nenhuma outra chamada.

    Por decisão do projeto, NÃO inclui projeção nem percentil por
    enquanto: projeção exigiria dados longitudinais (mais de uma
    aplicação do teste) e percentil exigiria comparação com os
    microdados nacionais - nenhum dos dois está implementado ainda.
    """
    aluno_nome: str
    serie: str
    materia: str
    pontuacao_final: float
    nivel_estimado: float
    descricao_nivel: str
    escala: list[NivelEscalaResponse]


class CadastroAlunoRequest(BaseModel):
    nome: str
    serie: str  # '2EF' | '5EF' | '9EF' | '3EM'
    data_nascimento: Optional[str] = None      # 'YYYY-MM-DD'
    escola: Optional[str] = None
    cidade: Optional[str] = None
    estado: Optional[str] = None               # sigla de 2 letras, ex: 'SP'
    responsavel_nome: Optional[str] = None
    responsavel_cpf: Optional[str] = None       # só dígitos, 11 caracteres
    responsavel_email: Optional[str] = None
    consentimento_lgpd: bool                    # obrigatório ser True para cadastrar


class AlunoResponse(BaseModel):
    id: int
    nome: str
    serie: str


# ------------------------------------------------------------
# Funções auxiliares de banco
# ------------------------------------------------------------
def buscar_faixa_niveis(conn, serie: str, materia: str) -> tuple[int, int, int]:
    """
    Retorna (nivel_min, nivel_max, nivel_inicial) para uma etapa/matéria,
    a partir do que está efetivamente cadastrado em NiveisProficiencia.

    nivel_min      = 1 (piso PRÁTICO do banco de questões - o nível 0
                     de NiveisProficiencia é uma faixa residual
                     "requer atenção especial", sem habilidade
                     testável associada, então não tem itens
                     cadastrados. Ele continua existindo só para
                     interpretar a pontuação final caso a média das
                     últimas respostas fique abaixo do nível 1.)
    nivel_max      = maior nível cadastrado para essa etapa/matéria
    nivel_inicial  = ponto médio entre o nível 1 e o nível máximo,
                     arredondado - representa o nível médio esperado
                     para quem está cursando a série.
    """
    cursor = conn.cursor()
    cursor.execute("""
        SELECT MAX(nivel)
        FROM NiveisProficiencia
        WHERE etapa = ? AND materia = ?
    """, serie, materia)
    nivel_max_tabela = cursor.fetchone()[0]

    if nivel_max_tabela is None:
        raise HTTPException(
            status_code=404,
            detail=f"Nenhuma escala de proficiência cadastrada para {serie}/{materia}."
        )

    nivel_min = 1
    nivel_inicial = round((nivel_min + nivel_max_tabela) / 2)
    return nivel_min, int(nivel_max_tabela), nivel_inicial


def buscar_info_teste(conn, teste_id: int):
    """Retorna (materia, aluno_id, serie) de um teste em uma única consulta,
    evitando repetir 3 SELECTs separados como na versão anterior."""
    cursor = conn.cursor()
    cursor.execute("""
        SELECT t.materia, t.aluno_id, a.serie
        FROM Testes t
        JOIN Alunos a ON a.id = t.aluno_id
        WHERE t.id = ?
    """, teste_id)
    row = cursor.fetchone()
    if row is None:
        raise HTTPException(status_code=404, detail="Teste não encontrado.")
    return row.materia, row.aluno_id, row.serie


def buscar_questao_por_nivel(conn, materia: str, serie: str, nivel: int, ja_respondidas: list[int]):
    """Busca uma questão aleatória no nível de dificuldade solicitado,
    evitando repetir questões já respondidas neste teste."""
    filtro_excluidas = ""
    params = [materia, serie, nivel]

    if ja_respondidas:
        placeholders = ",".join("?" for _ in ja_respondidas)
        filtro_excluidas = f"AND q.id NOT IN ({placeholders})"
        params += ja_respondidas
    # se ja_respondidas estiver vazia, nenhum filtro extra é aplicado -
    # antes isso gerava "NOT IN (NULL)", que zera o resultado sempre.

    query = f"""
        SELECT q.id, q.enunciado, q.alternativa_a, q.alternativa_b,
               q.alternativa_c, q.alternativa_d, q.resposta_correta
        FROM Questoes q
        JOIN Habilidades h ON h.id = q.habilidade_id
        WHERE h.materia = ? AND h.serie = ? AND q.nivel_dificuldade = ?
          {filtro_excluidas}
    """
    cursor = conn.cursor()
    cursor.execute(query, params)
    rows = cursor.fetchall()
    if not rows:
        return None
    return random.choice(rows)


def buscar_questao_com_fallback(conn, materia: str, serie: str, nivel: int,
                                 nivel_min: int, nivel_max: int, ja_respondidas: list[int]):
    """
    Tenta achar uma questão nova no nível exato pedido pelo algoritmo
    adaptativo. Se esse nível já estiver "esgotado" dentro do teste
    (todas as questões daquele nível já foram respondidas - o que
    acontece com frequência em testes curtos, mesmo com várias
    questões por nível, porque o aluno pode oscilar entre 2-3 níveis
    vizinhos várias vezes), expande a busca em ANEL ao redor do nível
    pedido (nivel-1/nivel+1, depois nivel-2/nivel+2, ...) antes de
    desistir. Isso é seguro para o cálculo final: reconstruir_estado
    usa o nível REAL da questão apresentada (nivel_dificuldade salvo
    no banco), não o nível que foi originalmente pedido.

    Como ÚLTIMO recurso (bancos muito pequenos), permite repetir uma
    questão já respondida no próprio nível pedido, para nunca deixar
    o endpoint travar com 404 no meio de um teste.

    Retorna a questão encontrada, ou None se a etapa/matéria não tiver
    NENHUMA questão cadastrada em nível nenhum (caso raro - banco vazio).
    """
    questao = buscar_questao_por_nivel(conn, materia, serie, nivel, ja_respondidas)
    if questao:
        return questao

    raio = 1
    while nivel - raio >= nivel_min or nivel + raio <= nivel_max:
        for candidato in (nivel - raio, nivel + raio):
            if nivel_min <= candidato <= nivel_max:
                questao = buscar_questao_por_nivel(conn, materia, serie, candidato, ja_respondidas)
                if questao:
                    return questao
        raio += 1

    # último recurso: repete uma questão já respondida no nível pedido
    return buscar_questao_por_nivel(conn, materia, serie, nivel, [])


def reconstruir_estado(conn, teste_id: int, nivel_inicial: int, nivel_min: int, nivel_max: int) -> EstadoTeste:
    """Reconstrói o estado adaptativo a partir do histórico salvo em
    RespostasTeste — assim a API fica stateless entre requisições."""
    cursor = conn.cursor()
    cursor.execute("""
        SELECT q.nivel_dificuldade, r.correta
        FROM RespostasTeste r
        JOIN Questoes q ON q.id = r.questao_id
        WHERE r.teste_id = ?
        ORDER BY r.ordem
    """, teste_id)
    historico = cursor.fetchall()

    estado = EstadoTeste(nivel_atual=nivel_inicial, nivel_min=nivel_min, nivel_max=nivel_max)
    for nivel, correta in historico:
        estado.nivel_atual = nivel  # reconstitui o nível em que a resposta foi dada
        resposta = Resposta.CORRETA if correta else Resposta.INCORRETA
        estado.registrar_resposta(resposta)
    return estado


def buscar_escala_niveis(conn, serie: str, materia: str) -> list[dict]:
    cursor = conn.cursor()
    cursor.execute("""
        SELECT nivel, pontuacao_min, pontuacao_max, descricao
        FROM NiveisProficiencia
        WHERE etapa = ? AND materia = ?
        ORDER BY nivel
    """, serie, materia)
    return [
        {"nivel": row.nivel, "pontuacao_min": float(row.pontuacao_min),
         "pontuacao_max": float(row.pontuacao_max) if row.pontuacao_max is not None else None,
         "descricao": row.descricao}
        for row in cursor.fetchall()
    ]


# ------------------------------------------------------------
# Endpoints
# ------------------------------------------------------------
@app.get("/testes/{teste_id}/resultado", response_model=ResultadoDetalhadoResponse)
def obter_resultado(teste_id: int):
    """Consumido pelo GraficoResultadoTeste.jsx assim que o teste é
    finalizado. Exige que /testes/responder já tenha calculado e salvo
    a pontuação final (Testes.pontuacao_final IS NOT NULL)."""
    conn = get_conn()
    cursor = conn.cursor()

    cursor.execute("""
        SELECT t.pontuacao_final, t.materia, a.nome, a.serie
        FROM Testes t
        JOIN Alunos a ON a.id = t.aluno_id
        WHERE t.id = ?
    """, teste_id)
    row = cursor.fetchone()

    if row is None:
        conn.close()
        raise HTTPException(status_code=404, detail="Teste não encontrado.")

    pontuacao_final, materia, aluno_nome, serie = row
    if pontuacao_final is None:
        conn.close()
        raise HTTPException(
            status_code=409,
            detail="Este teste ainda não foi finalizado - não há pontuação para exibir."
        )

    escala = buscar_escala_niveis(conn, serie, materia)
    conn.close()

    # descobre em qual nível a pontuação final se encaixa, para a descrição
    nivel_estimado = next(
        (n["nivel"] for n in escala
         if pontuacao_final >= n["pontuacao_min"]
         and (n["pontuacao_max"] is None or pontuacao_final < n["pontuacao_max"])),
        escala[-1]["nivel"] if escala else 0
    )
    descricao_nivel = next((n["descricao"] for n in escala if n["nivel"] == nivel_estimado), "")

    return ResultadoDetalhadoResponse(
        aluno_nome=aluno_nome,
        serie=serie,
        materia=materia,
        pontuacao_final=pontuacao_final,
        nivel_estimado=nivel_estimado,
        descricao_nivel=descricao_nivel,
        escala=[NivelEscalaResponse(**n) for n in escala],
    )


@app.post("/alunos", response_model=AlunoResponse)
def cadastrar_aluno(req: CadastroAlunoRequest):
    """
    Cadastra um aluno. Por ser uma criança, o cadastro só é aceito com
    o consentimento explícito do responsável (LGPD, art. 14) - por
    isso consentimento_lgpd é obrigatório e, se vier False, o cadastro
    é recusado com 400 em vez de silenciosamente ignorado.
    """
    if not req.consentimento_lgpd:
        raise HTTPException(
            status_code=400,
            detail="É necessário o consentimento do responsável (LGPD) para cadastrar o aluno."
        )

    cpf_digitos = None
    if req.responsavel_cpf:
        cpf_digitos = re.sub(r"\D", "", req.responsavel_cpf)
        if len(cpf_digitos) != 11:
            raise HTTPException(status_code=400, detail="CPF do responsável deve ter 11 dígitos.")

    conn = get_conn()
    cursor = conn.cursor()
    cursor.execute("""
        INSERT INTO Alunos (
            nome, serie, data_nascimento, escola, cidade, estado,
            responsavel_nome, responsavel_cpf, responsavel_email,
            consentimento_lgpd, consentimento_data
        )
        OUTPUT INSERTED.id, INSERTED.nome, INSERTED.serie
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, GETDATE())
    """,
        req.nome, req.serie, req.data_nascimento, req.escola, req.cidade, req.estado,
        req.responsavel_nome, cpf_digitos, req.responsavel_email, req.consentimento_lgpd
    )
    row = cursor.fetchone()
    conn.commit()
    conn.close()

    return AlunoResponse(id=row[0], nome=row[1], serie=row[2])


@app.post("/testes/iniciar", response_model=IniciarTesteResponse)
def iniciar_teste(req: IniciarTesteRequest):
    conn = get_conn()
    cursor = conn.cursor()

    nivel_min, nivel_max, nivel_inicial = buscar_faixa_niveis(conn, req.serie, req.materia)

    cursor.execute(
        "INSERT INTO Testes (aluno_id, materia, data_aplicacao) OUTPUT INSERTED.id VALUES (?, ?, GETDATE())",
        req.aluno_id, req.materia
    )
    teste_id = cursor.fetchone()[0]
    conn.commit()

    questao = buscar_questao_com_fallback(conn, req.materia, req.serie, nivel_inicial, nivel_min, nivel_max, [])
    conn.close()

    if questao is None:
        raise HTTPException(
            status_code=404,
            detail=f"Nenhuma questão disponível para {req.serie}/{req.materia} no nível inicial ({nivel_inicial})."
        )

    return IniciarTesteResponse(
        teste_id=teste_id,
        questao=QuestaoResponse(
            questao_id=questao.id,
            enunciado=questao.enunciado,
            alternativa_a=questao.alternativa_a,
            alternativa_b=questao.alternativa_b,
            alternativa_c=questao.alternativa_c,
            alternativa_d=questao.alternativa_d,
        ),
    )


@app.post("/testes/responder", response_model=Union[QuestaoResponse, ResultadoFinal])
def responder(req: ResponderRequest):
    conn = get_conn()
    cursor = conn.cursor()

    # busca a questão para conferir a resposta correta e o nível
    cursor.execute(
        "SELECT resposta_correta, nivel_dificuldade FROM Questoes WHERE id = ?",
        req.questao_id
    )
    row = cursor.fetchone()
    if row is None:
        raise HTTPException(status_code=404, detail="Questão não encontrada.")

    correta = (row.resposta_correta == req.resposta_dada.upper())

    # descobre a próxima ordem
    cursor.execute("SELECT COUNT(*) FROM RespostasTeste WHERE teste_id = ?", req.teste_id)
    ordem = cursor.fetchone()[0] + 1

    cursor.execute("""
        INSERT INTO RespostasTeste (teste_id, questao_id, resposta_dada, correta, ordem)
        VALUES (?, ?, ?, ?, ?)
    """, req.teste_id, req.questao_id, req.resposta_dada.upper(), correta, ordem)
    conn.commit()

    materia, aluno_id, serie = buscar_info_teste(conn, req.teste_id)
    nivel_min, nivel_max, nivel_inicial = buscar_faixa_niveis(conn, serie, materia)

    estado = reconstruir_estado(conn, req.teste_id, nivel_inicial, nivel_min, nivel_max)

    if estado.deve_encerrar(MAX_QUESTOES):
        escala = buscar_escala_niveis(conn, serie, materia)
        nivel_final = estado.nivel_final_estimado()
        pontuacao = calcular_pontuacao_final(nivel_final, escala)
        nivel_desc = next((n["descricao"] for n in escala if n["nivel"] == int(nivel_final)), "")

        cursor.execute(
            "UPDATE Testes SET pontuacao_final = ? WHERE id = ?",
            pontuacao, req.teste_id
        )
        conn.commit()
        conn.close()

        return ResultadoFinal(
            pontuacao_final=pontuacao,
            nivel_estimado=round(nivel_final, 2),
            descricao_nivel=nivel_desc,
        )

    # ainda não acabou -> busca próxima questão no novo nível
    ja_respondidas = [r[0] for r in cursor.execute(
        "SELECT questao_id FROM RespostasTeste WHERE teste_id = ?", req.teste_id
    ).fetchall()]

    proxima = buscar_questao_com_fallback(conn, materia, serie, estado.nivel_atual, nivel_min, nivel_max, ja_respondidas)
    conn.close()

    if proxima is None:
        raise HTTPException(
            status_code=404,
            detail=f"Sem mais questões disponíveis no nível {estado.nivel_atual}. Adicione mais itens ao banco."
        )

    return QuestaoResponse(
        questao_id=proxima.id,
        enunciado=proxima.enunciado,
        alternativa_a=proxima.alternativa_a,
        alternativa_b=proxima.alternativa_b,
        alternativa_c=proxima.alternativa_c,
        alternativa_d=proxima.alternativa_d,
    )
