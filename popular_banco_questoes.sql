-- ============================================================
-- BANCO DE QUESTÕES - 5º ano EF, Língua Portuguesa
-- Habilidades alinhadas às descrições da escala SAEB (níveis 1-4)
-- Questões de exemplo próprias, no mesmo espírito dos itens do SAEB
-- ============================================================
USE NivelaSAEB;
GO

-- ------------------------------------------------------------
-- HABILIDADES (equivalentes BNCC, mapeadas ao nível SAEB de origem)
-- ------------------------------------------------------------
INSERT INTO Habilidades (codigo_bncc, descricao, materia, serie) VALUES
('EF05LP-N1', 'Localizar informações explícitas em textos narrativos curtos, informativos e anúncios', 'Portugues', '5EF'),
('EF05LP-N2', 'Localizar informações explícitas em contos; reconhecer finalidade de receitas e manuais', 'Portugues', '5EF'),
('EF05LP-N3', 'Reconhecer relação de causa e consequência em poemas, contos e tirinhas', 'Portugues', '5EF'),
('EF05LP-N4', 'Identificar assunto principal e personagem em contos e letras de música', 'Portugues', '5EF'),
('EF05LP-N5', 'Reconhecer assunto em poemas e tirinhas; diferenciar opinião de fato em reportagens', 'Portugues', '5EF');
GO

-- ------------------------------------------------------------
-- QUESTÕES DE EXEMPLO
-- nivel_dificuldade usa a MESMA escala do SAEB (nível 1 a 9) para
-- que a lógica adaptativa (próximo passo) possa mapear direto.
-- ------------------------------------------------------------

DECLARE @h1 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N1');
DECLARE @h2 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N2');
DECLARE @h3 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N3');
DECLARE @h4 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N4');
DECLARE @h5 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N5');

INSERT INTO Questoes (habilidade_id, enunciado, alternativa_a, alternativa_b, alternativa_c, alternativa_d, resposta_correta, nivel_dificuldade)
VALUES
(@h1,
 N'Leia o anúncio: "Perdido gato laranja. Atende pelo nome de Simba. Última vez visto na Rua das Flores." Qual é o nome do gato perdido?',
 N'Rex', N'Simba', N'Laranja', N'Flores', 'B', 1),

(@h1,
 N'"Ana foi ao mercado comprar pão e leite para o café da manhã." O que Ana foi comprar?',
 N'Pão e leite', N'Frutas e verduras', N'Carne e arroz', N'Doces', 'A', 1),

(@h2,
 N'Em uma receita de bolo, a etapa "bata os ovos com o açúcar até formar um creme claro" tem como finalidade principal:',
 N'Decorar o bolo', N'Preparar a massa', N'Assar o bolo', N'Escolher os ingredientes', 'B', 2),

(@h3,
 N'"João esqueceu o guarda-chuva em casa. Por isso, chegou à escola todo molhado." Qual é a consequência de João ter esquecido o guarda-chuva?',
 N'Ele chegou cedo', N'Ele chegou todo molhado', N'Ele faltou à escola', N'Ele comprou um novo guarda-chuva', 'B', 3),

(@h4,
 N'Em um conto sobre uma raposa e um corvo, quem é o personagem principal que engana o outro para conseguir o queijo?',
 N'O corvo', N'A raposa', N'O queijo', N'A árvore', 'B', 4),

(@h5,
 N'"Este é, sem dúvida, o melhor livro que já li este ano!" Essa frase expressa:',
 N'Um fato comprovado', N'Uma opinião pessoal', N'Uma informação científica', N'Uma data histórica', 'B', 5);
GO

PRINT 'Habilidades e questões de exemplo (5EF - Português) inseridas com sucesso.';
