USE NivelaSAEB;
GO

-- DIAGNÓSTICO: quantas questões têm texto repetido dentro da mesma habilidade
SELECT habilidade_id, enunciado, COUNT(*) AS qtde_duplicadas
FROM Questoes
GROUP BY habilidade_id, enunciado
HAVING COUNT(*) > 1
ORDER BY habilidade_id;
