-- ============================================================
-- FIX: Questoes com habilidade_id NULL (lixo órfão) e Questoes
-- com conteúdo duplicado (mesma habilidade_id + mesmo enunciado)
-- ============================================================
USE NivelaSAEB;
GO

-- ------------------------------------------------------------
-- PASSO A - confira quantas linhas órfãs existem (habilidade_id NULL)
-- ------------------------------------------------------------
SELECT COUNT(*) AS qtde_orfas
FROM Questoes
WHERE habilidade_id IS NULL;
GO

-- ------------------------------------------------------------
-- PASSO B - confira os duplicados DE VERDADE (habilidade_id preenchido)
-- ------------------------------------------------------------
SELECT habilidade_id, enunciado, COUNT(*) AS qtde
FROM Questoes
WHERE habilidade_id IS NOT NULL
GROUP BY habilidade_id, enunciado
HAVING COUNT(*) > 1
ORDER BY habilidade_id;
GO

-- ------------------------------------------------------------
-- PASSO C - CORREÇÃO (dentro de transação - confira antes de COMMIT)
-- ------------------------------------------------------------
BEGIN TRAN;

-- 1) Remove as linhas órfãs (habilidade_id NULL).
--    Seguro: elas nunca aparecem nos testes (main.py usa INNER JOIN
--    com Habilidades), então não podem ter sido respondidas.
DELETE FROM Questoes
WHERE habilidade_id IS NULL;

-- 2) Para os duplicados de verdade, reaponta qualquer resposta já
--    registrada (RespostasTeste) para a questão de MENOR id do grupo,
--    antes de apagar as duplicatas.
;WITH manter AS (
    SELECT habilidade_id, enunciado, MIN(id) AS id_manter
    FROM Questoes
    WHERE habilidade_id IS NOT NULL
    GROUP BY habilidade_id, enunciado
)
UPDATE r
SET r.questao_id = m.id_manter
FROM RespostasTeste r
JOIN Questoes q ON q.id = r.questao_id
JOIN manter m ON m.habilidade_id = q.habilidade_id AND m.enunciado = q.enunciado
WHERE r.questao_id <> m.id_manter;

-- 3) Agora remove as questões duplicadas, mantendo só a de menor id
;WITH manter AS (
    SELECT habilidade_id, enunciado, MIN(id) AS id_manter
    FROM Questoes
    WHERE habilidade_id IS NOT NULL
    GROUP BY habilidade_id, enunciado
)
DELETE q
FROM Questoes q
JOIN manter m ON m.habilidade_id = q.habilidade_id AND m.enunciado = q.enunciado
WHERE q.id <> m.id_manter;

-- Confira antes de confirmar:
SELECT COUNT(*) AS ainda_orfas FROM Questoes WHERE habilidade_id IS NULL;

SELECT habilidade_id, enunciado, COUNT(*) AS qtde
FROM Questoes
WHERE habilidade_id IS NOT NULL
GROUP BY habilidade_id, enunciado
HAVING COUNT(*) > 1;
-- As duas consultas acima devem voltar ZERO linhas se estiver tudo certo.

-- Se estiver tudo certo, rode manualmente: COMMIT;
-- Se algo parecer errado, rode manualmente: ROLLBACK;

-- ------------------------------------------------------------
-- PASSO D - impedir que aconteça de novo (rode DEPOIS do COMMIT)
-- ------------------------------------------------------------
-- Cria uma coluna calculada com o "hash" do enunciado (necessário
-- porque enunciado costuma ser NVARCHAR(MAX), que não pode entrar
-- direto em um índice único) e um índice único sobre ela + habilidade_id.
--
-- ALTER TABLE Questoes ADD enunciado_hash AS CAST(HASHBYTES('SHA2_256', enunciado) AS VARBINARY(32)) PERSISTED;
-- GO
-- CREATE UNIQUE INDEX UQ_Questoes_habilidade_enunciado ON Questoes (habilidade_id, enunciado_hash);
-- GO
