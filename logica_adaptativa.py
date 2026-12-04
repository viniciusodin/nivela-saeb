"""
Lógica adaptativa do teste - Nivela SAEB
==========================================
Regras:
- Começa em um nível intermediário (nível 3, por exemplo)
- 2 acertos seguidos -> sobe 1 nível
- 2 erros seguidos -> desce 1 nível
- Erro isolado ou acerto isolado -> mantém o nível
- Encerra após um número fixo de questões (ex: 12) ou quando
  não há mais questões disponíveis no nível atual
- A pontuação final é calculada a partir do nível mais alto
  sustentado (não apenas o último nível alcançado)

Este módulo é puro em Python (sem FastAPI/SQL) para poder ser
testado isoladamente antes de conectar ao banco.
"""

from dataclasses import dataclass, field
from enum import Enum


class Resposta(Enum):
    CORRETA = "correta"
    INCORRETA = "incorreta"


@dataclass
class EstadoTeste:
    nivel_atual: int
    nivel_min: int
    nivel_max: int
    historico: list = field(default_factory=list)  # [(nivel, Resposta), ...]
    streak_acertos: int = 0
    streak_erros: int = 0

    def registrar_resposta(self, resposta: Resposta):
        self.historico.append((self.nivel_atual, resposta))

        if resposta == Resposta.CORRETA:
            self.streak_acertos += 1
            self.streak_erros = 0
        else:
            self.streak_erros += 1
            self.streak_acertos = 0

        # sobe/desce nível a cada 2 respostas seguidas do mesmo tipo
        if self.streak_acertos >= 2:
            self.nivel_atual = min(self.nivel_atual + 1, self.nivel_max)
            self.streak_acertos = 0  # reinicia contagem após mover
        elif self.streak_erros >= 2:
            self.nivel_atual = max(self.nivel_atual - 1, self.nivel_min)
            self.streak_erros = 0

    def deve_encerrar(self, max_questoes: int) -> bool:
        return len(self.historico) >= max_questoes

    def nivel_final_estimado(self) -> float:
        """
        Calcula o nível final como a MÉDIA dos níveis das últimas
        6 questões (ou todas, se houver menos que 6). Isso suaviza
        picos e evita que um único acerto de sorte no fim infle o resultado.
        """
        ultimas = self.historico[-6:] if len(self.historico) >= 6 else self.historico
        niveis = [n for n, _ in ultimas]
        return sum(niveis) / len(niveis)


def calcular_pontuacao_final(nivel_estimado: float, escala_niveis: list[dict]) -> float:
    """
    Converte um nível estimado (pode ser fracionário, ex: 4.5) em uma
    pontuação na escala real do SAEB (0-1000+), interpolando entre
    os cortes de pontuação mínima/máxima de cada nível.

    escala_niveis: lista de dicts vindos da tabela NiveisProficiencia,
    ordenada por 'nivel', cada um com {nivel, pontuacao_min, pontuacao_max}
    """
    nivel_baixo = int(nivel_estimado)
    fracao = nivel_estimado - nivel_baixo

    nivel_info = next((n for n in escala_niveis if n["nivel"] == nivel_baixo), None)
    if nivel_info is None:
        raise ValueError(f"Nível {nivel_baixo} não encontrado na escala fornecida")

    pmin = nivel_info["pontuacao_min"]
    pmax = nivel_info["pontuacao_max"]

    # se for o último nível (sem teto), usa uma extensão fixa para interpolar
    if pmax is None:
        pmax = pmin + 60

    return round(pmin + (pmax - pmin) * fracao, 1)


# ------------------------------------------------------------
# Exemplo de uso / teste manual
# ------------------------------------------------------------
if __name__ == "__main__":
    # Escala real do 5EF - Língua Portuguesa (extraída do SAEB)
    escala_5ef_portugues = [
        {"nivel": 0, "pontuacao_min": 0,   "pontuacao_max": 125},
        {"nivel": 1, "pontuacao_min": 125, "pontuacao_max": 150},
        {"nivel": 2, "pontuacao_min": 150, "pontuacao_max": 175},
        {"nivel": 3, "pontuacao_min": 175, "pontuacao_max": 200},
        {"nivel": 4, "pontuacao_min": 200, "pontuacao_max": 225},
        {"nivel": 5, "pontuacao_min": 225, "pontuacao_max": 250},
        {"nivel": 6, "pontuacao_min": 250, "pontuacao_max": 275},
        {"nivel": 7, "pontuacao_min": 275, "pontuacao_max": 300},
        {"nivel": 8, "pontuacao_min": 300, "pontuacao_max": 325},
        {"nivel": 9, "pontuacao_min": 325, "pontuacao_max": None},
    ]

    # simulação: criança começa no nível 3, acerta bastante
    teste = EstadoTeste(nivel_atual=3, nivel_min=0, nivel_max=9)

    sequencia_simulada = [
        Resposta.CORRETA, Resposta.CORRETA,   # sobe pro nível 4
        Resposta.CORRETA, Resposta.CORRETA,   # sobe pro nível 5
        Resposta.INCORRETA,                    # mantém (erro isolado)
        Resposta.CORRETA,
        Resposta.INCORRETA, Resposta.INCORRETA,  # desce pro nível 4
        Resposta.CORRETA, Resposta.CORRETA,   # sobe pro nível 5
        Resposta.CORRETA,
        Resposta.INCORRETA,
    ]

    for resposta in sequencia_simulada:
        if teste.deve_encerrar(max_questoes=12):
            break
        teste.registrar_resposta(resposta)

    print("Histórico (nível, resposta):")
    for nivel, resp in teste.historico:
        print(f"  nível {nivel}: {resp.value}")

    nivel_final = teste.nivel_final_estimado()
    pontuacao = calcular_pontuacao_final(nivel_final, escala_5ef_portugues)

    print(f"\nNível final estimado (média das últimas 6): {nivel_final:.2f}")
    print(f"Pontuação final na escala SAEB: {pontuacao}")
