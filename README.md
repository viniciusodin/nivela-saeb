# Nivela SAEB

API em FastAPI + SQL Server para aplicação de testes adaptativos alinhados às escalas de proficiência do SAEB (INEP), em Língua Portuguesa e Matemática, para 2º e 5º ano do Ensino Fundamental, 9º ano e 3º ano do Ensino Médio.

Projeto pessoal de Vinicius Vasconcelos Pereira — engenheiro de software Jr em transição para engenharia de dados.

## O que o projeto faz

Um aluno faz um teste de 12 questões. A cada resposta, a dificuldade da próxima questão se ajusta ao desempenho dele — é um teste adaptativo, não uma prova fixa. No final, o resultado sai na escala real do SAEB, com nível e descrição.

- **API (`main.py`)** — FastAPI com endpoints para cadastrar aluno, iniciar teste, responder questão e consultar o resultado detalhado.
- **Lógica adaptativa (`logica_adaptativa.py`)** — módulo puro em Python, sem dependência de banco ou de API, para poder ser testado isoladamente: 2 acertos seguidos sobem 1 nível, 2 erros seguidos descem 1 nível, erro ou acerto isolado mantém o nível. O nível final é a média dos níveis das últimas 6 questões, convertida em pontuação na escala SAEB por interpolação.
- **Banco de dados (SQL Server)** — tabelas `Alunos`, `Testes`, `RespostasTeste`, `Questoes`, `Habilidades` e `NiveisProficiencia`. Os scripts SQL populam as escalas oficiais do SAEB e o banco de questões, e incluem diagnósticos e correções de qualidade de dados.
- **Simulador (`simular_teste.py`)** — roda o fluxo completo contra a API real via HTTP (iniciar → responder → resultado), sem precisar do frontend.

## Arquitetura

```
Frontend React (não incluído neste repositório)
        │  HTTP (localhost:3000 / 5173)
        ▼
FastAPI (main.py) ── pyodbc ──► SQL Server Express (localhost\SQLEXPRESS)
        │                          Banco: NivelaSAEB
        ▼
logica_adaptativa.py (regras do teste, sem I/O)
```

## Endpoints

| Método | Rota | O que faz |
| --- | --- | --- |
| `POST` | `/alunos` | Cadastra um aluno. Exige `consentimento_lgpd: true` do responsável (LGPD, art. 14) e valida o CPF do responsável (11 dígitos). |
| `POST` | `/testes/iniciar` | Cria o teste e devolve a 1ª questão, no nível inicial calculado a partir da escala daquela etapa/matéria. |
| `POST` | `/testes/responder` | Registra a resposta, atualiza o nível adaptativo e devolve a próxima questão — ou o resultado final, quando o teste completa 12 questões. |
| `GET` | `/testes/{teste_id}/resultado` | Devolve pontuação final, nível estimado, descrição e a escala completa de níveis (payload consumido pelo gráfico do frontend). |

A documentação interativa da API está em `Nivela_SAEB_API_-_Swagger_UI.pdf`. Com a API rodando, o Swagger UI também fica disponível em `http://127.0.0.1:8000/docs`.

## Como rodar

Pré-requisitos: Python 3.10+, SQL Server Express local com o banco `NivelaSAEB` e as tabelas `Alunos`, `Testes`, `RespostasTeste`, `Questoes`, `Habilidades` e `NiveisProficiencia` criadas.

> Atenção: este repositório ainda não inclui o script de criação do schema dessas tabelas — ele precisa ser adicionado (ver "Próximos passos").

```bash
pip install -r requirements.txt
```

### 1. Popular o banco (nesta ordem, no SQL Server Management Studio ou similar)

```sql
-- Escalas oficiais de proficiência do SAEB (INEP, 2020)
popular_escalas_saeb.sql

-- Banco de questões: 5EF Língua Portuguesa (níveis 1-4)
popular_banco_questoes.sql

-- Complemento: 2EF, 5EF Matemática, 9EF e 3EM
popular_banco_questoes_completo.sql

-- Reforço: 2ª questão por nível (evita esgotar o nível no meio do teste)
popular_banco_questoes_reforco.sql

-- Migração de nomenclatura (rodar antes de subir esta versão do main.py)
fix_materia_naming.sql

-- Cadastro completo do aluno (escola, cidade, responsável, LGPD)
atualizar_cadastro_aluno.sql
```

### 2. Subir a API

```bash
uvicorn main:app --reload
```

A API sobe em `http://127.0.0.1:8000`.

### 3. Simular um teste

```bash
python simular_teste.py
```

O simulador inicia um teste, responde as 12 questões e consulta o resultado final. Ajuste `ALUNO_ID`, `MATERIA`, `SERIE` e `ESTRATEGIA` no topo do arquivo.

## Estrutura

```
.
├── main.py                                # API FastAPI + SQL Server
├── logica_adaptativa.py                   # Regras do teste adaptativo (puro Python)
├── simular_teste.py                       # Simulador do fluxo completo via HTTP
├── Nivela_SAEB_API_-_Swagger_UI.pdf       # Documentação da API
├── popular_escalas_saeb.sql               # Escalas de proficiência do SAEB (INEP, 2020)
├── popular_banco_questoes.sql             # Questões 5EF Língua Portuguesa
├── popular_banco_questoes_completo.sql    # Questões 2EF, 5EF Matemática, 9EF, 3EM
├── popular_banco_questoes_reforco.sql     # 2ª questão por nível
├── fix_materia_naming.sql                 # Migração: unifica "LinguaPortuguesa"
├── fix_habilidades_duplicadas.sql         # Correção: habilidades com mesmo codigo_bncc
├── fix_questoes_duplicadas.sql            # Correção: questões órfãs e duplicadas
├── passo2_isolado.sql                     # Correção de duplicadas em transação (com ROLLBACK)
├── checar_colunas_alunos.sql              # Diagnóstico: colunas da tabela Alunos
├── checar_questoes_duplicadas.sql         # Diagnóstico: questões com texto repetido
├── atualizar_cadastro_aluno.sql           # Migração: cadastro completo do aluno
└── requirements.txt
```

## Qualidade de dados — o coração deste projeto

Boa parte do trabalho aqui não é a API, e sim deixar o banco confiável. Os scripts de `fix_*` e `checar_*` documentam problemas reais encontrados e como foram resolvidos:

- **Habilidades duplicadas** — os scripts de população não verificavam se a habilidade já existia; rodar duas vezes duplicava linhas e quebrava consultas por `codigo_bncc` (erro 512, subconsulta com mais de um valor).
- **Questões duplicadas e órfãs** — questões com `habilidade_id` NULL e questões com o mesmo enunciado na mesma habilidade.
- **Divergência de nomenclatura** — `NiveisProficiencia` usava `LinguaPortuguesa` e `Habilidades` usava `Portugues`; a busca da escala na finalização do teste sempre falhava. A migração `fix_materia_naming.sql` unifica tudo em `LinguaPortuguesa` / `Matematica`.
- **Bug `NOT IN (NULL)`** — na primeira questão do teste, a lista de respondidas vinha vazia e o filtro gerava `q.id NOT IN (NULL)`, que em SQL é sempre UNKNOWN e retornava zero linhas. O filtro só é incluído quando há IDs para excluir.
- **Nível sem questões** — quando um nível se esgota no meio do teste, a busca expande em anel (nível ±1, ±2…) e, como último recurso, permite repetir uma questão, para o teste nunca travar com 404.

## Dados

Os microdados do SAEB 2023 (INEP) **não estão neste repositório**: são arquivos CSV pesados, acima do limite do GitHub. As questões cadastradas pelos scripts `popular_banco_questoes*.sql` são questões de exemplo próprias, no mesmo espírito dos itens do SAEB — não são itens oficiais. As escalas de proficiência em `popular_escalas_saeb.sql` são as oficiais, extraídas de "Escalas de Proficiência do Saeb" e "Escalas de Proficiência do Saeb - BNCC" (INEP, 2020).

## Tecnologias

Python 3, FastAPI, Pydantic, pyodbc, SQL Server (T-SQL), `requests` (simulador).

## Limitações e próximos passos

- A string de conexão está fixa em `main.py` (`localhost\SQLEXPRESS`, autenticação Windows) — mover para variável de ambiente.
- Não há script de criação do schema das tabelas principais (`Alunos`, `Testes`, `RespostasTeste`, `Questoes`, `Habilidades`) — hoje elas precisam existir antes de rodar os scripts de população.
- Sem testes automatizados (`pytest`) — a lógica adaptativa tem um exemplo manual no `__main__` de `logica_adaptativa.py`, e o fluxo da API é validado pelo `simular_teste.py`.
- O frontend React (`nivela-saeb-frontend`, com o `GraficoResultadoTeste.jsx`) não está neste repositório.
- Próximos passos: criar o script de schema, extrair a conexão para variável de ambiente e cobrir `logica_adaptativa.py` com testes automatizados.
