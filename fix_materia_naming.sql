-- ============================================================
-- MIGRAÇÃO: unifica o nome da matéria em "LinguaPortuguesa"
-- ============================================================
-- NiveisProficiencia já usa "LinguaPortuguesa" / "Matematica".
-- Habilidades (e, por join, Questoes) usava "Portugues" / "Matematica".
-- Essa divergência quebrava a busca da escala na finalização do
-- teste (buscar_escala_niveis não encontrava a matéria "Portugues").
-- Rode esta migração ANTES de subir a versão corrigida do main.py.
-- ============================================================
USE NivelaSAEB;
GO

UPDATE Habilidades
SET materia = 'LinguaPortuguesa'
WHERE materia = 'Portugues';
GO

PRINT 'Materia unificada em Habilidades: Portugues -> LinguaPortuguesa.';

-- Lembrete: a partir de agora, ao popular novas habilidades/questões
-- (9EF, 3EM etc.), use sempre 'LinguaPortuguesa' e 'Matematica' —
-- os mesmos valores usados em NiveisProficiencia — e o mesmo valor
-- deve ser enviado no campo "materia" do IniciarTesteRequest pelo
-- frontend.
