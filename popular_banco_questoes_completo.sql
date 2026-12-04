-- ============================================================
-- BANCO DE QUESTÕES - COMPLEMENTO
-- Cobre as combinações etapa/matéria que ainda não tinham itens:
--   2EF (Português e Matemática)
--   5EF Matemática (Português já tinha níveis 1-5, aqui completamos 6-9)
--   9EF (Português e Matemática)
--   3EM (Português e Matemática)
-- 1 questão por nível de dificuldade real da escala (nível 0 não
-- recebe item - ver nota no main.py sobre o piso adaptativo prático).
-- materia usa sempre 'LinguaPortuguesa' / 'Matematica', alinhado com
-- NiveisProficiencia (rodar fix_materia_naming.sql antes, se ainda
-- não rodou).
-- ============================================================
USE NivelaSAEB;
GO

-- ============================================================
-- 2º ANO EF - LÍNGUA PORTUGUESA (níveis 1 a 8)
-- ============================================================
INSERT INTO Habilidades (codigo_bncc, descricao, materia, serie) VALUES
('EF02LP-N1', 'Relacionar sons a letras; ler palavras dissílabas/trissílabas com apoio de imagem', 'LinguaPortuguesa', '2EF'),
('EF02LP-N2', 'Ler palavras polissílabas com apoio de imagem', 'LinguaPortuguesa', '2EF'),
('EF02LP-N3', 'Ler frases simples e compostas; escrever palavras com estrutura silábica variada', 'LinguaPortuguesa', '2EF'),
('EF02LP-N4', 'Escrever textos curtos com propósito comunicativo (ex: convite)', 'LinguaPortuguesa', '2EF'),
('EF02LP-N5', 'Localizar informação explícita em textos curtos; inferir assunto em cartaz/tirinha', 'LinguaPortuguesa', '2EF'),
('EF02LP-N6', 'Reconhecer finalidade de textos (cartaz, lista de compras)', 'LinguaPortuguesa', '2EF'),
('EF02LP-N7', 'Inferir informação/assunto em textos de média extensão', 'LinguaPortuguesa', '2EF'),
('EF02LP-N8', 'Inferir informação/assunto em textos longos', 'LinguaPortuguesa', '2EF');
GO

DECLARE @h1 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02LP-N1');
DECLARE @h2 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02LP-N2');
DECLARE @h3 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02LP-N3');
DECLARE @h4 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02LP-N4');
DECLARE @h5 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02LP-N5');
DECLARE @h6 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02LP-N6');
DECLARE @h7 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02LP-N7');
DECLARE @h8 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02LP-N8');

INSERT INTO Questoes (habilidade_id, enunciado, alternativa_a, alternativa_b, alternativa_c, alternativa_d, resposta_correta, nivel_dificuldade)
VALUES
(@h1, N'A figura mostra uma BOLA. Qual das palavras abaixo é o nome dessa figura?',
 N'BOLA', N'BOLO', N'MOLA', N'ROLA', 'A', 1),

(@h2, N'A figura mostra uma BORBOLETA. Qual das palavras abaixo é o nome dessa figura?',
 N'BORBOLETA', N'BONECA', N'BOTA', N'BOLSA', 'A', 2),

(@h3, N'Complete a frase: "O menino ___ com a bola no quintal." Qual palavra completa corretamente?',
 N'brincou', N'brinco', N'brincos', N'brincar', 'A', 3),

(@h4, N'Você quer convidar um amigo para sua festa de aniversário. Qual das opções abaixo é o jeito certo de começar um convite?',
 N'"Era uma vez..."', N'"Você está convidado para minha festa!"', N'"Ingredientes: 2 ovos, 1 xícara de leite"', N'"Notícia: choveu ontem"', 'B', 4),

(@h5, N'Cartaz: "PROMOÇÃO! Sorvete pela metade do preço só hoje." Sobre o que fala esse cartaz?',
 N'Uma promoção de sorvete', N'A previsão do tempo', N'Um jogo de futebol', N'Uma receita de bolo', 'A', 5),

(@h6, N'Uma lista de compras serve para:',
 N'Contar uma história', N'Lembrar o que precisa comprar', N'Explicar uma brincadeira', N'Anunciar um filme', 'B', 6),

(@h7, N'Texto: "Marina adora ler antes de dormir. Toda noite, ela escolhe um livro diferente da estante e lê algumas páginas até ficar com sono." O que Marina faz antes de dormir?',
 N'Assiste TV', N'Lê um livro', N'Toma banho', N'Faz lição de casa', 'B', 7),

(@h8, N'Texto: "O sol nasceu cedo naquele domingo. As crianças da vila acordaram animadas, pois era dia de festa junina. Bandeirinhas coloridas enfeitavam as ruas, e o cheiro de milho cozido já se espalhava pelo ar." Qual é o assunto principal desse texto?',
 N'Um dia de festa junina', N'Uma tempestade', N'Uma viagem de ônibus', N'Um jogo de futebol', 'A', 8);
GO

-- ============================================================
-- 2º ANO EF - MATEMÁTICA (níveis 1 a 8)
-- ============================================================
INSERT INTO Habilidades (codigo_bncc, descricao, materia, serie) VALUES
('EF02MA-N1', 'Reconhecer figuras geométricas básicas; comparar comprimentos', 'Matematica', '2EF'),
('EF02MA-N2', 'Associar números de duas ordens; comparar idades/quantidades', 'Matematica', '2EF'),
('EF02MA-N3', 'Resolver problemas aditivos e multiplicativos simples com apoio de imagem', 'Matematica', '2EF'),
('EF02MA-N4', 'Associar número de três ordens; resolver problemas de transformação', 'Matematica', '2EF'),
('EF02MA-N5', 'Calcular subtrações sem reagrupamento; resolver problemas multiplicativos', 'Matematica', '2EF'),
('EF02MA-N6', 'Identificar valor posicional; resolver problemas com reagrupamento', 'Matematica', '2EF'),
('EF02MA-N7', 'Ordenar números; resolver problemas aditivos com reagrupamento', 'Matematica', '2EF'),
('EF02MA-N8', 'Resolver parcialmente problemas mais complexos de transformação', 'Matematica', '2EF');
GO

DECLARE @h1 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02MA-N1');
DECLARE @h2 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02MA-N2');
DECLARE @h3 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02MA-N3');
DECLARE @h4 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02MA-N4');
DECLARE @h5 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02MA-N5');
DECLARE @h6 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02MA-N6');
DECLARE @h7 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02MA-N7');
DECLARE @h8 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF02MA-N8');

INSERT INTO Questoes (habilidade_id, enunciado, alternativa_a, alternativa_b, alternativa_c, alternativa_d, resposta_correta, nivel_dificuldade)
VALUES
(@h1, N'Qual figura geométrica tem 3 lados?',
 N'Quadrado', N'Círculo', N'Triângulo', N'Retângulo', 'C', 1),

(@h2, N'João tem 14 anos e Pedro tem 9 anos. Quem é mais velho?',
 N'João', N'Pedro', N'Têm a mesma idade', N'Não é possível saber', 'A', 2),

(@h3, N'Maria tinha 3 maçãs e ganhou mais 2. Com quantas maçãs ela ficou?',
 N'4', N'5', N'6', N'3', 'B', 3),

(@h4, N'Uma caixa tinha 120 bolinhas. Foram retiradas 20 bolinhas. Com quantas bolinhas a caixa ficou?',
 N'100', N'140', N'110', N'90', 'A', 4),

(@h5, N'Calcule: 48 - 15 = ?',
 N'33', N'43', N'23', N'38', 'A', 5),

(@h6, N'No número 275, qual algarismo está na casa das dezenas?',
 N'2', N'7', N'5', N'0', 'B', 6),

(@h7, N'Coloque em ordem do menor para o maior: 34, 12, 58, 9.',
 N'9, 12, 34, 58', N'58, 34, 12, 9', N'12, 9, 34, 58', N'9, 34, 12, 58', 'A', 7),

(@h8, N'Uma turma tinha 32 alunos. Entraram 5 novos alunos e depois 3 alunos saíram de transferência. Com quantos alunos a turma ficou?',
 N'34', N'40', N'30', N'37', 'A', 8);
GO

-- ============================================================
-- 5º ANO EF - LÍNGUA PORTUGUESA (completa níveis 6 a 9)
-- ============================================================
INSERT INTO Habilidades (codigo_bncc, descricao, materia, serie) VALUES
('EF05LP-N6', 'Reconhecer finalidade de verbetes, fábulas e charges', 'LinguaPortuguesa', '5EF'),
('EF05LP-N7', 'Reconhecer gênero textual por comparação; inferir efeito de humor', 'LinguaPortuguesa', '5EF'),
('EF05LP-N8', 'Identificar assunto e opinião em contos e cartas do leitor', 'LinguaPortuguesa', '5EF'),
('EF05LP-N9', 'Identificar opinião em fábulas; reconhecer sentido de advérbios', 'LinguaPortuguesa', '5EF');
GO

DECLARE @h6 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N6');
DECLARE @h7 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N7');
DECLARE @h8 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N8');
DECLARE @h9 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N9');

INSERT INTO Questoes (habilidade_id, enunciado, alternativa_a, alternativa_b, alternativa_c, alternativa_d, resposta_correta, nivel_dificuldade)
VALUES
(@h6, N'Um verbete de dicionário tem como principal finalidade:',
 N'Contar uma história engraçada', N'Explicar o significado de uma palavra', N'Convencer o leitor a comprar algo', N'Descrever uma paisagem', 'B', 6),

(@h7, N'Charge: um político é desenhado com um nariz enorme dizendo "Eu sempre falo a verdade!". O humor dessa charge vem de:',
 N'Uma contradição entre a fala e o desenho', N'Uma explicação científica', N'Uma receita culinária', N'Uma notícia de esporte', 'A', 7),

(@h8, N'Carta do leitor: "Gostei muito da reportagem sobre reciclagem, mas acho que faltou falar sobre o custo dos materiais recicláveis." Qual é a opinião do leitor sobre a reportagem?',
 N'Achou completa e perfeita', N'Gostou, mas sentiu falta de um ponto', N'Não gostou de nada', N'Não leu a reportagem', 'B', 8),

(@h9, N'Na fábula "A Cigarra e a Formiga", qual é a lição (opinião implícita do autor)?',
 N'É preciso se preparar para o futuro', N'Cantar é mais importante que trabalhar', N'Formigas são más', N'O verão nunca acaba', 'A', 9);
GO

-- ============================================================
-- 5º ANO EF - MATEMÁTICA (níveis 1 a 10)
-- ============================================================
INSERT INTO Habilidades (codigo_bncc, descricao, materia, serie) VALUES
('EF05MA-N1', 'Determinar área por contagem em malha quadriculada', 'Matematica', '5EF'),
('EF05MA-N2', 'Resolver problemas de adição de dinheiro; localizar dados em tabelas/gráficos', 'Matematica', '5EF'),
('EF05MA-N3', 'Localizar pontos em malha quadriculada; reconhecer formas geométricas', 'Matematica', '5EF'),
('EF05MA-N4', 'Multiplicar/dividir números naturais; reconhecer frações simples', 'Matematica', '5EF'),
('EF05MA-N5', 'Localizar pontos entre fixos; resolver subtração com reagrupamento', 'Matematica', '5EF'),
('EF05MA-N6', 'Resolver problemas com porcentagens simples (25%,50%); interpretar tabelas', 'Matematica', '5EF'),
('EF05MA-N7', 'Interpretar movimentação com referencial; converter medidas', 'Matematica', '5EF'),
('EF05MA-N8', 'Determinar área de figura não convexa; resolver grandezas proporcionais', 'Matematica', '5EF'),
('EF05MA-N9', 'Reconhecer frações equivalentes; resolver problemas de combinatória', 'Matematica', '5EF'),
('EF05MA-N10', 'Reconhecer quadriláteros com lados perpendiculares e mesma medida', 'Matematica', '5EF');
GO

DECLARE @h1 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05MA-N1');
DECLARE @h2 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05MA-N2');
DECLARE @h3 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05MA-N3');
DECLARE @h4 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05MA-N4');
DECLARE @h5 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05MA-N5');
DECLARE @h6 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05MA-N6');
DECLARE @h7 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05MA-N7');
DECLARE @h8 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05MA-N8');
DECLARE @h9 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05MA-N9');
DECLARE @h10 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05MA-N10');

INSERT INTO Questoes (habilidade_id, enunciado, alternativa_a, alternativa_b, alternativa_c, alternativa_d, resposta_correta, nivel_dificuldade)
VALUES
(@h1, N'Uma figura desenhada em malha quadriculada ocupa exatamente 12 quadradinhos inteiros. Qual é a área dessa figura, em quadradinhos?',
 N'10', N'12', N'14', N'16', 'B', 1),

(@h2, N'Ana comprou um caderno de R$ 8,00 e uma caneta de R$ 3,50. Quanto ela gastou no total?',
 N'R$ 11,00', N'R$ 11,50', N'R$ 12,00', N'R$ 10,50', 'B', 2),

(@h3, N'Em uma malha quadriculada, um ponto está 3 casas à direita e 2 casas acima da origem. Quais são as coordenadas desse ponto?',
 N'(3, 2)', N'(2, 3)', N'(3, 3)', N'(2, 2)', 'A', 3),

(@h4, N'Uma pizza foi dividida em 4 pedaços iguais. Que fração representa 1 pedaço dessa pizza?',
 N'1/2', N'1/3', N'1/4', N'1/8', 'C', 4),

(@h5, N'Calcule: 152 - 78 = ?',
 N'74', N'84', N'64', N'86', 'A', 5),

(@h6, N'Em uma turma de 40 alunos, 50% foram ao passeio. Quantos alunos foram ao passeio?',
 N'10', N'15', N'20', N'25', 'C', 6),

(@h7, N'Um carro saiu de casa e andou 5 km para o norte e depois 3 km para o leste. Em relação ao ponto de partida, o carro está localizado a:',
 N'Nordeste do ponto de partida', N'Sudoeste do ponto de partida', N'Exatamente no ponto de partida', N'Ao sul do ponto de partida', 'A', 7),

(@h8, N'Uma figura em formato de "L" desenhada em malha quadriculada pode ter sua área calculada:',
 N'Somando a área de dois retângulos que a compõem', N'Multiplicando o perímetro por 2', N'Contando apenas os vértices', N'Não é possível calcular a área', 'A', 8),

(@h9, N'As frações 2/4 e 1/2 representam a mesma quantidade. Elas são chamadas de:',
 N'Frações impróprias', N'Frações equivalentes', N'Frações decimais', N'Frações negativas', 'B', 9),

(@h10, N'Um quadrilátero que tem todos os lados com a mesma medida e todos os ângulos retos (90°) é um:',
 N'Retângulo', N'Losango', N'Quadrado', N'Trapézio', 'C', 10);
GO

-- ============================================================
-- 9º ANO EF - LÍNGUA PORTUGUESA (níveis 1 a 8)
-- ============================================================
INSERT INTO Habilidades (codigo_bncc, descricao, materia, serie) VALUES
('EF09LP-N1', 'Reconhecer expressões de linguagem científica/jornalística', 'LinguaPortuguesa', '9EF'),
('EF09LP-N2', 'Localizar informação em romances/crônicas; identificar tema em poemas/charges', 'LinguaPortuguesa', '9EF'),
('EF09LP-N3', 'Reconhecer finalidade de abaixo-assinado/verbetes; inferir tema/ideia principal', 'LinguaPortuguesa', '9EF'),
('EF09LP-N4', 'Reconhecer opiniões distintas; inferir tema/tese/ideia principal', 'LinguaPortuguesa', '9EF'),
('EF09LP-N5', 'Localizar informação principal em reportagens; diferenciar argumentos', 'LinguaPortuguesa', '9EF'),
('EF09LP-N6', 'Identificar ideia principal e elementos narrativos; diferenciar fato de opinião', 'LinguaPortuguesa', '9EF'),
('EF09LP-N7', 'Localizar informação explícita, ideia principal e humor em textos diversos', 'LinguaPortuguesa', '9EF'),
('EF09LP-N8', 'Localizar ideia principal em manuais/teses; diferenciar fatos de opiniões', 'LinguaPortuguesa', '9EF');
GO

DECLARE @h1 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09LP-N1');
DECLARE @h2 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09LP-N2');
DECLARE @h3 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09LP-N3');
DECLARE @h4 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09LP-N4');
DECLARE @h5 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09LP-N5');
DECLARE @h6 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09LP-N6');
DECLARE @h7 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09LP-N7');
DECLARE @h8 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09LP-N8');

INSERT INTO Questoes (habilidade_id, enunciado, alternativa_a, alternativa_b, alternativa_c, alternativa_d, resposta_correta, nivel_dificuldade)
VALUES
(@h1, N'"O estudo constatou uma correlação estatisticamente significativa entre as variáveis analisadas." Esse trecho é típico de qual tipo de texto?',
 N'Um conto de fadas', N'Um texto científico', N'Uma letra de música', N'Um bilhete pessoal', 'B', 1),

(@h2, N'Em uma crônica, o narrador relata que "a fila do ônibus, àquela hora, já parecia um ritual sagrado de paciência." Qual é o tom dessa crônica?',
 N'Irônico/bem-humorado', N'Trágico', N'Puramente informativo', N'Publicitário', 'A', 2),

(@h3, N'Um abaixo-assinado é um documento cuja finalidade principal é:',
 N'Contar uma piada', N'Reunir assinaturas para reivindicar algo', N'Vender um produto', N'Registrar uma receita culinária', 'B', 3),

(@h4, N'Em um debate sobre uniforme escolar, um aluno defende que "o uniforme reduz desigualdades", enquanto outro afirma que "o uniforme tira a liberdade de expressão". Essas falas representam:', 
 N'A mesma opinião com palavras diferentes', N'Opiniões distintas sobre o mesmo tema', N'Um erro de digitação', N'Uma informação científica comprovada', 'B', 4),

(@h5, N'Reportagem: "Segundo especialistas, o aumento do uso de telas por crianças pode impactar o sono. Já alguns pais afirmam não notar diferença na rotina dos filhos." Qual trecho representa um argumento baseado em evidência, e não em opinião pessoal?',
 N'A fala dos especialistas', N'A fala de alguns pais', N'Nenhum dos dois', N'Os dois igualmente', 'A', 5),

(@h6, N'Texto: "Era madrugada quando o vento começou a soprar mais forte. João sentiu, pela primeira vez, verdadeiro medo daquela floresta." Isso é um exemplo de:',
 N'Um fato jornalístico', N'Um trecho narrativo com clímax de tensão', N'Uma opinião em carta do leitor', N'Um verbete de dicionário', 'B', 6),

(@h7, N'Tirinha: um personagem planta uma semente e, no quadro seguinte, aparece regando um guarda-chuva por engano. O efeito de humor vem de:',
 N'Uma coincidência sem sentido nenhum', N'Uma confusão proposital entre objetos parecidos', N'Uma explicação científica sobre plantas', N'Um erro de impressão', 'B', 7),

(@h8, N'Manual de instruções: "Não utilize o aparelho próximo à água." Isso é:',
 N'Uma opinião do fabricante', N'Um fato comprovado cientificamente', N'Uma instrução de segurança', N'Uma sugestão de decoração', 'C', 8);
GO

-- ============================================================
-- 9º ANO EF - MATEMÁTICA (níveis 1 a 9)
-- ============================================================
INSERT INTO Habilidades (codigo_bncc, descricao, materia, serie) VALUES
('EF09MA-N1', 'Reconhecer maior/menor número racional; interpretar tabelas/gráficos', 'Matematica', '9EF'),
('EF09MA-N2', 'Reconhecer fração parte-todo; associar quantia monetária a decimal', 'Matematica', '9EF'),
('EF09MA-N3', 'Resolver problemas com números inteiros; interpretar gráficos de setores', 'Matematica', '9EF'),
('EF09MA-N4', 'Localizar pontos no plano cartesiano; converter unidades de medida', 'Matematica', '9EF'),
('EF09MA-N5', 'Associar situação-problema a equações de 1º grau; resolver porcentagens', 'Matematica', '9EF'),
('EF09MA-N6', 'Usar Teorema de Pitágoras; resolver problemas com raiz quadrada', 'Matematica', '9EF'),
('EF09MA-N7', 'Resolver equações do 2º grau; determinar média aritmética', 'Matematica', '9EF'),
('EF09MA-N8', 'Determinar área de figuras compostas; resolver grandezas inversamente proporcionais', 'Matematica', '9EF'),
('EF09MA-N9', 'Resolver problemas com soma de ângulos internos de polígonos', 'Matematica', '9EF');
GO

DECLARE @h1 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09MA-N1');
DECLARE @h2 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09MA-N2');
DECLARE @h3 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09MA-N3');
DECLARE @h4 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09MA-N4');
DECLARE @h5 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09MA-N5');
DECLARE @h6 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09MA-N6');
DECLARE @h7 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09MA-N7');
DECLARE @h8 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09MA-N8');
DECLARE @h9 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF09MA-N9');

INSERT INTO Questoes (habilidade_id, enunciado, alternativa_a, alternativa_b, alternativa_c, alternativa_d, resposta_correta, nivel_dificuldade)
VALUES
(@h1, N'Qual dos números racionais abaixo é o maior?',
 N'0,45', N'0,5', N'0,405', N'0,099', 'B', 1),

(@h2, N'Uma pizza foi dividida em 8 pedaços e 3 foram comidos. Que fração da pizza foi comida?',
 N'3/5', N'3/8', N'5/8', N'8/3', 'B', 2),

(@h3, N'Calcule: (-8) + 15 - (-3) = ?',
 N'10', N'4', N'20', N'-10', 'A', 3),

(@h4, N'O ponto (4, -2) está localizado em qual quadrante do plano cartesiano?',
 N'1º quadrante', N'2º quadrante', N'3º quadrante', N'4º quadrante', 'D', 4),

(@h5, N'Um número somado a 7 é igual a 20. Qual é esse número?',
 N'27', N'13', N'14', N'3', 'B', 5),

(@h6, N'Um triângulo retângulo tem catetos de 3 cm e 4 cm. Qual é a medida da hipotenusa?',
 N'5 cm', N'6 cm', N'7 cm', N'12 cm', 'A', 6),

(@h7, N'Resolva a equação: x² - 5x + 6 = 0. Quais são as raízes?',
 N'2 e 3', N'1 e 6', N'-2 e -3', N'0 e 5', 'A', 7),

(@h8, N'Se 6 pessoas terminam uma tarefa em 4 horas, quantas horas 12 pessoas levariam para terminar a mesma tarefa, trabalhando no mesmo ritmo?',
 N'8 horas', N'6 horas', N'2 horas', N'4 horas', 'C', 8),

(@h9, N'Qual é a soma dos ângulos internos de um hexágono (polígono de 6 lados)?',
 N'360°', N'540°', N'720°', N'900°', 'C', 9);
GO

-- ============================================================
-- 3ª SÉRIE EM - LÍNGUA PORTUGUESA (níveis 1 a 8)
-- ============================================================
INSERT INTO Habilidades (codigo_bncc, descricao, materia, serie) VALUES
('EM3LP-N1', 'Identificar elementos narrativos; reconhecer causa/consequência em lendas', 'LinguaPortuguesa', '3EM'),
('EM3LP-N2', 'Reconhecer ideia comum entre gêneros diferentes; inferir efeito verbal/não verbal', 'LinguaPortuguesa', '3EM'),
('EM3LP-N3', 'Localizar informação em artigos de opinião; reconhecer variantes linguísticas', 'LinguaPortuguesa', '3EM'),
('EM3LP-N4', 'Identificar argumento em contos; reconhecer ironia e efeito de humor', 'LinguaPortuguesa', '3EM'),
('EM3LP-N5', 'Localizar informação em resumos; reconhecer causa/consequência em ensaios', 'LinguaPortuguesa', '3EM'),
('EM3LP-N6', 'Reconhecer efeitos estilísticos em poemas; comparar opiniões distintas', 'LinguaPortuguesa', '3EM'),
('EM3LP-N7', 'Identificar ideia central e argumento em textos complexos', 'LinguaPortuguesa', '3EM'),
('EM3LP-N8', 'Reconhecer efeito de sentido de recursos morfossintáticos avançados', 'LinguaPortuguesa', '3EM');
GO

DECLARE @h1 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3LP-N1');
DECLARE @h2 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3LP-N2');
DECLARE @h3 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3LP-N3');
DECLARE @h4 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3LP-N4');
DECLARE @h5 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3LP-N5');
DECLARE @h6 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3LP-N6');
DECLARE @h7 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3LP-N7');
DECLARE @h8 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3LP-N8');

INSERT INTO Questoes (habilidade_id, enunciado, alternativa_a, alternativa_b, alternativa_c, alternativa_d, resposta_correta, nivel_dificuldade)
VALUES
(@h1, N'Em uma lenda regional, o personagem desrespeita a natureza e, como consequência, é amaldiçoado. Essa estrutura de "ação e punição" é uma característica típica de:',
 N'Lendas e mitos', N'Manuais técnicos', N'Notícias de jornal', N'Bulas de remédio', 'A', 1),

(@h2, N'Um poema e uma propaganda podem compartilhar a mesma ideia de "valorizar o tempo com a família", mesmo usando linguagens diferentes (verbal e visual). Isso mostra que:',
 N'Gêneros diferentes nunca têm nada em comum', N'Gêneros diferentes podem expressar a mesma ideia por meios distintos', N'Só poemas têm ideias', N'Propagandas não têm mensagem alguma', 'B', 2),

(@h3, N'Em um artigo de opinião sobre redes sociais, a expressão "mano, isso tá osso" apareceria, tipicamente, em qual contexto?',
 N'Uma citação de fala informal/coloquial', N'Um dado estatístico oficial', N'Um título de livro científico', N'Uma norma jurídica', 'A', 3),

(@h4, N'Em um conto, um personagem avarento é descrito como "generosíssimo" logo depois de recusar ajuda a um mendigo. Esse recurso é:',
 N'Uma descrição literal', N'Uma ironia', N'Uma informação factual', N'Uma didascália', 'B', 4),

(@h5, N'Um resumo de livro tem como função principal:',
 N'Reproduzir o texto original palavra por palavra', N'Apresentar as ideias centrais de forma condensada', N'Substituir a necessidade de ler o livro completo com opinião pessoal', N'Criticar duramente o autor', 'B', 5),

(@h6, N'Em um poema, a repetição da letra "s" em "o sussurro suave do vento sopra" é um recurso sonoro chamado:',
 N'Rima', N'Aliteração', N'Metáfora', N'Hipérbole', 'B', 6),

(@h7, N'Um texto complexo apresenta duas teses opostas sobre um tema polêmico, com dados e citações de especialistas para cada lado. Para identificar a ideia central de cada bloco argumentativo, o leitor deve:',
 N'Ler apenas o título', N'Identificar a tese defendida e os argumentos que a sustentam em cada bloco', N'Ignorar os dados apresentados', N'Escolher aleatoriamente um lado', 'B', 7),

(@h8, N'Na frase "Se tivesse estudado, teria passado", o uso do modo verbal indica:',
 N'Uma certeza absoluta sobre o futuro', N'Uma hipótese não realizada no passado', N'Uma ordem direta', N'Um fato comprovado no presente', 'B', 8);
GO

-- ============================================================
-- 3ª SÉRIE EM - MATEMÁTICA (níveis 1 a 10)
-- ============================================================
INSERT INTO Habilidades (codigo_bncc, descricao, materia, serie) VALUES
('EM3MA-N1', 'Associar tabelas a informações textuais/gráficas', 'Matematica', '3EM'),
('EM3MA-N2', 'Reconhecer coordenadas no plano; zeros de função gráfica', 'Matematica', '3EM'),
('EM3MA-N3', 'Reconhecer valor máximo de função quadrática; resolver proporcionalidade', 'Matematica', '3EM'),
('EM3MA-N4', 'Determinar lei de função linear; resolver sistemas de equações lineares', 'Matematica', '3EM'),
('EM3MA-N5', 'Resolver sistemas de 3 equações; probabilidade de união de eventos', 'Matematica', '3EM'),
('EM3MA-N6', 'Usar Teorema de Pitágoras; determinar zeros de função quadrática', 'Matematica', '3EM'),
('EM3MA-N7', 'Usar razões trigonométricas; resolver problemas com permutação', 'Matematica', '3EM'),
('EM3MA-N8', 'Determinar volume de sólidos; reconhecer função trigonométrica', 'Matematica', '3EM'),
('EM3MA-N9', 'Resolver geometria analítica avançada (circunferências, volumes)', 'Matematica', '3EM'),
('EM3MA-N10', 'Resolver sistemas de 3 equações lineares na forma matricial', 'Matematica', '3EM');
GO

DECLARE @h1 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3MA-N1');
DECLARE @h2 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3MA-N2');
DECLARE @h3 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3MA-N3');
DECLARE @h4 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3MA-N4');
DECLARE @h5 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3MA-N5');
DECLARE @h6 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3MA-N6');
DECLARE @h7 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3MA-N7');
DECLARE @h8 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3MA-N8');
DECLARE @h9 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3MA-N9');
DECLARE @h10 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EM3MA-N10');

INSERT INTO Questoes (habilidade_id, enunciado, alternativa_a, alternativa_b, alternativa_c, alternativa_d, resposta_correta, nivel_dificuldade)
VALUES
(@h1, N'Uma tabela mostra que a temperatura subiu de 20°C às 8h para 28°C às 14h. Qual foi a variação de temperatura nesse período?',
 N'6°C', N'8°C', N'48°C', N'4°C', 'B', 1),

(@h2, N'O gráfico de uma função corta o eixo x no ponto (3, 0). O zero dessa função é:',
 N'x = 0', N'x = 3', N'x = -3', N'y = 3', 'B', 2),

(@h3, N'A função f(x) = -x² + 4x tem valor máximo em qual ponto do eixo x?',
 N'x = 1', N'x = 2', N'x = 4', N'x = -2', 'B', 3),

(@h4, N'Uma função linear passa pelos pontos (0, 2) e (1, 5). Qual é a lei dessa função?',
 N'f(x) = 3x + 2', N'f(x) = 2x + 3', N'f(x) = x + 2', N'f(x) = 5x', 'A', 4),

(@h5, N'Em um baralho de 52 cartas, qual é a probabilidade de tirar um rei OU uma carta de copas (considerando que o rei de copas conta uma vez só)?',
 N'16/52', N'17/52', N'4/52', N'13/52', 'B', 5),

(@h6, N'A função f(x) = x² - 9 tem seus zeros em:',
 N'x = 3 e x = -3', N'x = 9 e x = -9', N'x = 0 e x = 9', N'x = 3 apenas', 'A', 6),

(@h7, N'Em um triângulo retângulo, o ângulo de 30° tem cateto oposto de 5 cm. Sabendo que sen(30°) = 0,5, qual é a medida da hipotenusa?',
 N'10 cm', N'5 cm', N'2,5 cm', N'15 cm', 'A', 7),

(@h8, N'Um cilindro tem raio 3 cm e altura 10 cm. Qual é o seu volume, aproximadamente (use π ≈ 3,14)?',
 N'282,6 cm³', N'94,2 cm³', N'188,4 cm³', N'30 cm³', 'A', 8),

(@h9, N'Uma circunferência tem centro (2, 3) e raio 5. Qual é a equação dessa circunferência?',
 N'(x-2)² + (y-3)² = 25', N'(x+2)² + (y+3)² = 5', N'(x-2)² + (y-3)² = 5', N'x² + y² = 25', 'A', 9),

(@h10, N'Um sistema de 3 equações lineares com 3 incógnitas, ao ser escrito na forma matricial, é representado por:',
 N'Uma matriz de coeficientes multiplicada pelo vetor de incógnitas, igual ao vetor de termos independentes', N'Apenas uma equação isolada', N'Um gráfico de barras', N'Uma tabela de frequências', 'A', 10);
GO

PRINT 'Banco de questões completo: 2EF, 5EF (Matemática + complemento LP), 9EF e 3EM inseridos.';
