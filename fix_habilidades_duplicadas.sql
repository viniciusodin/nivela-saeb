-- ============================================================
-- FIX: Habilidades duplicadas (mesmo codigo_bncc em mais de uma linha)
-- ============================================================
-- Causa: os scripts de população (popular_banco_questoes*.sql) não
-- verificam se a habilidade já existe antes de inserir - se um deles
-- for executado duas vezes, duplica as linhas de Habilidades.
-- Isso quebra qualquer "SELECT id FROM Habilidades WHERE codigo_bncc = ?"
-- (erro 512: subconsulta com mais de 1 valor).
-- ============================================================
USE NivelaSAEB;
GO

-- ------------------------------------------------------------
-- PASSO 1 - DIAGNÓSTICO (rode isso primeiro e veja o resultado)
-- ------------------------------------------------------------
SELECT codigo_bncc, COUNT(*) AS qtde_duplicadas
FROM Habilidades
GROUP BY codigo_bncc
HAVING COUNT(*) > 1
ORDER BY codigo_bncc;
GO

-- ------------------------------------------------------------
-- PASSO 2 - CORREÇÃO (dentro de uma transação, seguro para conferir
-- antes de confirmar - se algo parecer errado, dá pra dar ROLLBACK)
-- ------------------------------------------------------------
BEGIN TRAN;

-- Para cada codigo_bncc duplicado, decide manter a linha de MENOR id
;WITH manter AS (
    SELECT codigo_bncc, MIN(id) AS id_manter
    FROM Habilidades
    GROUP BY codigo_bncc
)
-- Reaponta qualquer Questao que esteja ligada a uma habilidade
-- "duplicada" (que será apagada) para a habilidade que vamos manter
UPDATE q
SET q.habilidade_id = m.id_manter
FROM Questoes q
JOIN Habilidades h ON h.id = q.habilidade_id
JOIN manter m ON m.codigo_bncc = h.codigo_bncc
WHERE q.habilidade_id <> m.id_manter;

-- Agora remove as linhas duplicadas de Habilidades (mantém só 1 por codigo_bncc)
;WITH manter AS (
    SELECT codigo_bncc, MIN(id) AS id_manter
    FROM Habilidades
    GROUP BY codigo_bncc
)
DELETE h
FROM Habilidades h
JOIN manter m ON m.codigo_bncc = h.codigo_bncc
WHERE h.id <> m.id_manter;

-- Confira o resultado antes de confirmar:
SELECT codigo_bncc, COUNT(*) AS qtde
FROM Habilidades
GROUP BY codigo_bncc
HAVING COUNT(*) > 1;
-- Se a consulta acima não retornar NENHUMA linha, está tudo certo.

-- Se estiver tudo certo, rode: COMMIT;
-- Se algo parecer errado, rode: ROLLBACK;
-- (não rode os dois - escolha um e execute manualmente)

-- ------------------------------------------------------------
-- PASSO 3 - IMPEDIR QUE ISSO ACONTEÇA DE NOVO
-- ------------------------------------------------------------
-- Depois de confirmar o COMMIT acima, rode isto separadamente:
-- ALTER TABLE Habilidades ADD CONSTRAINT UQ_Habilidades_codigo_bncc UNIQUE (codigo_bncc);
--
-- A partir daí, se algum script de população for rodado 2x por engano,
-- o SQL Server vai barrar com um erro de violação de constraint em vez
-- de duplicar silenciosamente - muito mais fácil de perceber na hora.
