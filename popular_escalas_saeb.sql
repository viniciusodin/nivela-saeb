-- ============================================================
-- ESCALAS DE PROFICIÊNCIA DO SAEB - dados oficiais extraídos de:
-- "Escalas de Proficiência do Saeb.pdf" e
-- "Escalas de Proficiência do Saeb - BNCC.pdf" (INEP, 2020)
-- ============================================================
-- Substitui a tabela FaixasProficiencia (4 bandas fixas) por uma
-- estrutura que reflete a escala REAL do SAEB (8 a 10 níveis por
-- etapa/matéria). Isso é mais rico que o modelo Star (4 bandas),
-- então ajustamos o schema:

DROP TABLE IF EXISTS NiveisProficiencia;
GO

CREATE TABLE NiveisProficiencia (
    id INT IDENTITY PRIMARY KEY,
    etapa NVARCHAR(20) NOT NULL,       -- '2EF','5EF','9EF','3EM'
    materia NVARCHAR(30) NOT NULL,     -- 'LinguaPortuguesa','Matematica','CienciasNatureza','CienciasHumanas'
    nivel INT NOT NULL,                -- 0 (ou 'abaixo de 1') a 10, conforme a etapa
    pontuacao_min DECIMAL(6,1) NOT NULL,
    pontuacao_max DECIMAL(6,1) NULL,   -- NULL = sem teto (nível mais alto)
    descricao NVARCHAR(MAX)            -- resumo do que o estudante provavelmente sabe fazer
);
GO

-- ============================================================
-- 2º ANO EF - LÍNGUA PORTUGUESA (alfabetização)
-- ============================================================
INSERT INTO NiveisProficiencia (etapa, materia, nivel, pontuacao_min, pontuacao_max, descricao) VALUES
('2EF','LinguaPortuguesa',0,   0, 650, 'Não domina habilidades do primeiro conjunto de testes'),
('2EF','LinguaPortuguesa',1, 650, 675, 'Relaciona sons a letras; lê palavras dissílabas/trissílabas com apoio de imagem'),
('2EF','LinguaPortuguesa',2, 675, 700, 'Lê palavras polissílabas com apoio de imagem'),
('2EF','LinguaPortuguesa',3, 700, 725, 'Lê frases simples e compostas; escreve palavras com estrutura silábica variada'),
('2EF','LinguaPortuguesa',4, 725, 750, 'Escreve textos curtos com propósito comunicativo (ex: convite)'),
('2EF','LinguaPortuguesa',5, 750, 775, 'Localiza informação explícita em textos curtos; infere assunto em cartaz/tirinha'),
('2EF','LinguaPortuguesa',6, 775, 800, 'Reconhece finalidade de textos (cartaz, lista de compras)'),
('2EF','LinguaPortuguesa',7, 800, 825, 'Infere informação/assunto em textos de média extensão'),
('2EF','LinguaPortuguesa',8, 825, NULL,'Infere informação/assunto em textos longos');

-- ============================================================
-- 2º ANO EF - MATEMÁTICA
-- ============================================================
INSERT INTO NiveisProficiencia (etapa, materia, nivel, pontuacao_min, pontuacao_max, descricao) VALUES
('2EF','Matematica',0,   0, 650, 'Não domina habilidades do primeiro conjunto de testes'),
('2EF','Matematica',1, 650, 675, 'Reconhece figuras geométricas básicas; compara comprimentos'),
('2EF','Matematica',2, 675, 700, 'Associa números de duas ordens; compara idades/quantidades'),
('2EF','Matematica',3, 700, 725, 'Resolve problemas aditivos e multiplicativos simples com apoio de imagem'),
('2EF','Matematica',4, 725, 750, 'Associa número de três ordens; resolve problemas de transformação'),
('2EF','Matematica',5, 750, 775, 'Calcula subtrações sem reagrupamento; resolve problemas multiplicativos'),
('2EF','Matematica',6, 775, 800, 'Identifica valor posicional; resolve problemas com reagrupamento'),
('2EF','Matematica',7, 800, 825, 'Ordena números; resolve problemas aditivos com reagrupamento'),
('2EF','Matematica',8, 825, NULL,'Resolve parcialmente problemas mais complexos de transformação');

-- ============================================================
-- 5º ANO EF - LÍNGUA PORTUGUESA
-- ============================================================
INSERT INTO NiveisProficiencia (etapa, materia, nivel, pontuacao_min, pontuacao_max, descricao) VALUES
('5EF','LinguaPortuguesa',0,   0, 125, 'Requer atenção especial - habilidades muito elementares não demonstradas'),
('5EF','LinguaPortuguesa',1, 125, 150, 'Localiza informações explícitas em textos narrativos curtos'),
('5EF','LinguaPortuguesa',2, 150, 175, 'Localiza informações em contos; reconhece finalidade de receitas/manuais'),
('5EF','LinguaPortuguesa',3, 175, 200, 'Localiza info em propagandas; reconhece causa/consequência'),
('5EF','LinguaPortuguesa',4, 200, 225, 'Identifica assunto/personagem em contos e letras de música'),
('5EF','LinguaPortuguesa',5, 225, 250, 'Reconhece assunto em poemas/tirinhas; diferencia opinião de fato'),
('5EF','LinguaPortuguesa',6, 250, 275, 'Reconhece finalidade de verbetes/fábulas/charges'),
('5EF','LinguaPortuguesa',7, 275, 300, 'Reconhece gênero textual por comparação; infere efeito de humor'),
('5EF','LinguaPortuguesa',8, 300, 325, 'Identifica assunto/opinião em contos e cartas do leitor'),
('5EF','LinguaPortuguesa',9, 325, NULL,'Identifica opinião em fábulas; reconhece sentido de advérbios');

-- ============================================================
-- 5º ANO EF - MATEMÁTICA
-- ============================================================
INSERT INTO NiveisProficiencia (etapa, materia, nivel, pontuacao_min, pontuacao_max, descricao) VALUES
('5EF','Matematica',0,   0, 125, 'Requer atenção especial - habilidades muito elementares não demonstradas'),
('5EF','Matematica',1, 125, 150, 'Determina área por contagem em malha quadriculada'),
('5EF','Matematica',2, 150, 175, 'Resolve problemas de adição de dinheiro; localiza dados em tabelas/gráficos'),
('5EF','Matematica',3, 175, 200, 'Localiza pontos em malha quadriculada; reconhece formas geométricas'),
('5EF','Matematica',4, 200, 225, 'Multiplica/divide números naturais; reconhece frações simples'),
('5EF','Matematica',5, 225, 250, 'Localiza pontos entre fixos; resolve subtração com reagrupamento'),
('5EF','Matematica',6, 250, 275, 'Resolve problemas com porcentagens simples (25%,50%); interpreta tabelas'),
('5EF','Matematica',7, 275, 300, 'Interpreta movimentação com referencial; converte medidas'),
('5EF','Matematica',8, 300, 325, 'Determina área de figura não convexa; resolve grandezas proporcionais'),
('5EF','Matematica',9, 325, 350, 'Reconhece frações equivalentes; resolve problemas de combinatória'),
('5EF','Matematica',10,350, NULL,'Reconhece quadriláteros com lados perpendiculares e mesma medida');

-- ============================================================
-- 9º ANO EF - LÍNGUA PORTUGUESA
-- ============================================================
INSERT INTO NiveisProficiencia (etapa, materia, nivel, pontuacao_min, pontuacao_max, descricao) VALUES
('9EF','LinguaPortuguesa',0,   0, 200, 'Requer atenção especial - habilidades muito elementares não demonstradas'),
('9EF','LinguaPortuguesa',1, 200, 225, 'Reconhece expressões de linguagem científica/jornalística'),
('9EF','LinguaPortuguesa',2, 225, 250, 'Localiza info em romances/crônicas; identifica tema em poemas/charges'),
('9EF','LinguaPortuguesa',3, 250, 275, 'Reconhece finalidade de abaixo-assinado/verbetes; infere tema/ideia principal'),
('9EF','LinguaPortuguesa',4, 275, 300, 'Reconhece opiniões distintas; infere tema/tese/ideia principal'),
('9EF','LinguaPortuguesa',5, 300, 325, 'Localiza informação principal em reportagens; diferencia argumentos'),
('9EF','LinguaPortuguesa',6, 325, 350, 'Identifica ideia principal e elementos narrativos; diferencia fato de opinião'),
('9EF','LinguaPortuguesa',7, 350, 375, 'Localiza info explícita, ideia principal e humor em textos diversos'),
('9EF','LinguaPortuguesa',8, 375, NULL,'Localiza ideia principal em manuais/teses; diferencia fatos de opiniões');

-- ============================================================
-- 9º ANO EF - MATEMÁTICA
-- ============================================================
INSERT INTO NiveisProficiencia (etapa, materia, nivel, pontuacao_min, pontuacao_max, descricao) VALUES
('9EF','Matematica',0,   0, 200, 'Requer atenção especial - habilidades muito elementares não demonstradas'),
('9EF','Matematica',1, 200, 225, 'Reconhece maior/menor número racional; interpreta tabelas/gráficos'),
('9EF','Matematica',2, 225, 250, 'Reconhece fração parte-todo; associa quantia monetária a decimal'),
('9EF','Matematica',3, 250, 275, 'Resolve problemas com números inteiros; interpreta gráficos de setores'),
('9EF','Matematica',4, 275, 300, 'Localiza pontos no plano cartesiano; converte unidades de medida'),
('9EF','Matematica',5, 300, 325, 'Associa situação-problema a equações de 1º grau; resolve porcentagens'),
('9EF','Matematica',6, 325, 350, 'Usa Teorema de Pitágoras; resolve problemas com raiz quadrada'),
('9EF','Matematica',7, 350, 375, 'Resolve equações do 2º grau; determina média aritmética'),
('9EF','Matematica',8, 375, 400, 'Determina área de figuras compostas; resolve grandezas inversamente proporcionais'),
('9EF','Matematica',9, 400, NULL,'Resolve problemas com soma de ângulos internos de polígonos');

-- ============================================================
-- 3ª SÉRIE EM - LÍNGUA PORTUGUESA
-- ============================================================
INSERT INTO NiveisProficiencia (etapa, materia, nivel, pontuacao_min, pontuacao_max, descricao) VALUES
('3EM','LinguaPortuguesa',0,   0, 225, 'Requer atenção especial - habilidades muito elementares não demonstradas'),
('3EM','LinguaPortuguesa',1, 225, 250, 'Identifica elementos narrativos; reconhece causa/consequência em lendas'),
('3EM','LinguaPortuguesa',2, 250, 275, 'Reconhece ideia comum entre gêneros diferentes; infere efeito verbal/não verbal'),
('3EM','LinguaPortuguesa',3, 275, 300, 'Localiza info em artigos de opinião; reconhece variantes linguísticas'),
('3EM','LinguaPortuguesa',4, 300, 325, 'Identifica argumento em contos; reconhece ironia e efeito de humor'),
('3EM','LinguaPortuguesa',5, 325, 350, 'Localiza info em resumos; reconhece causa/consequência em ensaios'),
('3EM','LinguaPortuguesa',6, 350, 375, 'Reconhece efeitos estilísticos em poemas; compara opiniões distintas'),
('3EM','LinguaPortuguesa',7, 375, 400, 'Identifica ideia central e argumento em textos complexos'),
('3EM','LinguaPortuguesa',8, 400, NULL,'Reconhece efeito de sentido de recursos morfossintáticos avançados');

-- ============================================================
-- 3ª SÉRIE EM - MATEMÁTICA
-- ============================================================
INSERT INTO NiveisProficiencia (etapa, materia, nivel, pontuacao_min, pontuacao_max, descricao) VALUES
('3EM','Matematica',0,   0, 225, 'Requer atenção especial - habilidades muito elementares não demonstradas'),
('3EM','Matematica',1, 225, 250, 'Associa tabelas a informações textuais/gráficas'),
('3EM','Matematica',2, 250, 275, 'Reconhece coordenadas no plano; zeros de função gráfica'),
('3EM','Matematica',3, 275, 300, 'Reconhece valor máximo de função quadrática; resolve proporcionalidade'),
('3EM','Matematica',4, 300, 325, 'Determina lei de função linear; resolve sistemas de equações lineares'),
('3EM','Matematica',5, 325, 350, 'Resolve sistemas de 3 equações; probabilidade de união de eventos'),
('3EM','Matematica',6, 350, 375, 'Usa Teorema de Pitágoras; determina zeros de função quadrática'),
('3EM','Matematica',7, 375, 400, 'Usa razões trigonométricas; resolve problemas com permutação'),
('3EM','Matematica',8, 400, 425, 'Determina volume de sólidos; reconhece função trigonométrica'),
('3EM','Matematica',9, 425, 450, 'Resolve geometria analítica avançada (circunferências, volumes)'),
('3EM','Matematica',10,450, NULL,'Resolve sistemas de 3 equações lineares na forma matricial');
GO

PRINT 'Escalas de proficiência do SAEB inseridas com sucesso.';
