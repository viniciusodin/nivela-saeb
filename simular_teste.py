"""
Simulador de teste completo - Nivela SAEB
============================================
Roda o fluxo inteiro (iniciar -> responder até finalizar -> consultar
resultado) chamando a API real via HTTP, sem precisar clicar no Swagger.

Uso:
    pip install requests --break-system-packages
    python simular_teste.py

Por padrão, responde SEMPRE CERTO (pra ver o aluno subir até o topo da
escala) ou SEMPRE ERRADO (pra ver ele descer até o fundo) ou ALEATÓRIO
(mistura os dois) - escolha no ESTRATEGIA abaixo.

Importante: como o script não sabe de antemão qual é a resposta CERTA
de cada questão (isso só existe no banco, não vem na resposta da API -
e não deveria vir, senão qualquer um "colaria" o teste), a estratégia
"sempre certo" na verdade sorteia entre A/B/C/D e só funciona bem pra
observar o COMPORTAMENTO do algoritmo adaptativo (sobe/desce/mantém),
não pra garantir 100% de acerto. Se quiser testar um caminho específico
(ex: sempre acertar de verdade), rode com ESTRATEGIA = "manual" e
informe as respostas certas na lista RESPOSTAS_MANUAIS.
"""

import requests
import sys

API_BASE_URL = "http://127.0.0.1:8000"

# Troque para "sempre_a", "aleatorio" ou "manual"
ESTRATEGIA = "aleatorio"

# Só usado se ESTRATEGIA == "manual" - lista de respostas na ordem em
# que as questões forem aparecendo (A/B/C/D)
RESPOSTAS_MANUAIS = ["B", "B", "A", "B", "B", "A", "B", "A", "B", "A", "B", "A"]

# Dados do teste a iniciar - ajuste para um aluno_id que exista de verdade
ALUNO_ID = 2
MATERIA = "LinguaPortuguesa"   # ou "Matematica"
SERIE = "5EF"                  # "2EF" | "5EF" | "9EF" | "3EM"


def escolher_resposta(indice_questao):
    import random
    if ESTRATEGIA == "sempre_a":
        return "A"
    if ESTRATEGIA == "manual":
        if indice_questao < len(RESPOSTAS_MANUAIS):
            return RESPOSTAS_MANUAIS[indice_questao]
        return "A"
    return random.choice(["A", "B", "C", "D"])


def main():
    print(f"Iniciando teste: aluno_id={ALUNO_ID}, materia={MATERIA}, serie={SERIE}\n")

    resp = requests.post(f"{API_BASE_URL}/testes/iniciar", json={
        "aluno_id": ALUNO_ID,
        "materia": MATERIA,
        "serie": SERIE,
    })

    if resp.status_code != 200:
        print(f"ERRO ao iniciar teste ({resp.status_code}): {resp.text}")
        sys.exit(1)

    dados = resp.json()
    teste_id = dados["teste_id"]
    questao = dados["questao"]
    print(f"Teste iniciado - teste_id = {teste_id}\n")

    indice = 0
    while True:
        resposta = escolher_resposta(indice)
        print(f"[{indice + 1}] Questão {questao['questao_id']}: {questao['enunciado'][:70]}...")
        print(f"    Respondendo: {resposta}")

        resp = requests.post(f"{API_BASE_URL}/testes/responder", json={
            "teste_id": teste_id,
            "questao_id": questao["questao_id"],
            "resposta_dada": resposta,
        })

        if resp.status_code != 200:
            print(f"\nERRO ao responder ({resp.status_code}): {resp.text}")
            sys.exit(1)

        dados = resp.json()

        if dados.get("finalizado"):
            print("\n" + "=" * 50)
            print("TESTE FINALIZADO")
            print(f"  Pontuação final:  {dados['pontuacao_final']}")
            print(f"  Nível estimado:   {dados['nivel_estimado']}")
            print(f"  Descrição:        {dados['descricao_nivel']}")
            print("=" * 50)
            break

        questao = dados
        indice += 1

    # Consulta o endpoint que o GraficoResultadoTeste.jsx usa, para
    # conferir que ele também está respondendo certo
    print(f"\nConsultando GET /testes/{teste_id}/resultado ...")
    resp = requests.get(f"{API_BASE_URL}/testes/{teste_id}/resultado")
    if resp.status_code == 200:
        print("OK - payload do gráfico:")
        print(resp.json())
    else:
        print(f"ERRO ({resp.status_code}): {resp.text}")


if __name__ == "__main__":
    main()
