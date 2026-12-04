-- ============================================================
-- BANCO DE QUESTÕES - REFORÇO (2ª questão por nível)
-- Evita o 404 "sem mais questões disponíveis" quando o aluno
-- volta a um nível já visitado dentro do mesmo teste de 12
-- questões. Usa as Habilidades já cadastradas (não recria).
-- Nível 1 do 5EF-LinguaPortuguesa já tinha 2 questões, então
-- não recebe uma terceira aqui.
-- ============================================================
USE NivelaSAEB;
GO

-- ============================================================
-- 2º ANO EF - LÍNGUA PORTUGUESA
-- ============================================================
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
(@h1, N'A figura mostra um PATO. Qual das palavras abaixo é o nome dessa figura?',
 N'PATO', N'GATO', N'RATO', N'PALITO', 'A', 1),

(@h2, N'A figura mostra um ABACAXI. Qual das palavras abaixo é o nome dessa figura?',
 N'ABACAXI', N'ABACATE', N'ABELHA', N'ARMÁRIO', 'A', 2),

(@h3, N'Complete a frase: "A menina ___ no parque com os amigos." Qual palavra completa corretamente?',
 N'brincou', N'brinco', N'brincos', N'brincar', 'A', 3),

(@h4, N'Você quer avisar a turma sobre uma excursão. Qual das opções abaixo é o jeito certo de começar um aviso?',
 N'"Era uma vez uma excursão..."', N'"Atenção, alunos: excursão marcada para sexta-feira!"', N'"Receita: misture os ingredientes"', N'"Gostei muito do passeio"', 'B', 4),

(@h5, N'Cartaz: "Fechado para reforma. Voltamos em breve." Sobre o que fala esse cartaz?',
 N'Uma loja fechada temporariamente', N'Uma festa de aniversário', N'Um jogo de futebol', N'Uma receita de bolo', 'A', 5),

(@h6, N'Uma receita de bolo serve para:',
 N'Contar uma história', N'Ensinar como preparar um alimento', N'Anunciar um filme', N'Descrever uma paisagem', 'B', 6),

(@h7, N'Texto: "Pedro adora jogar futebol com os amigos no final da tarde. Ele sempre chega correndo do colégio para não perder o jogo." O que Pedro faz no final da tarde?',
 N'Joga futebol com os amigos', N'Assiste TV', N'Faz lição de casa', N'Dorme cedo', 'A', 7),

(@h8, N'Texto: "A família de Clara decidiu viajar para a praia nas férias. Eles arrumaram as malas, encheram o carro de brinquedos e partiram bem cedo, ansiosos para sentir a areia quente nos pés." Qual é o assunto principal desse texto?',
 N'Uma viagem de férias para a praia', N'Um dia de aula', N'Uma tempestade', N'Uma receita culinária', 'A', 8);
GO

-- ============================================================
-- 2º ANO EF - MATEMÁTICA
-- ============================================================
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
(@h1, N'Qual figura geométrica tem 4 lados iguais?',
 N'Triângulo', N'Círculo', N'Quadrado', N'Losango irregular', 'C', 1),

(@h2, N'Marina tem 27 figurinhas e Lucas tem 31. Quem tem mais figurinhas?',
 N'Marina', N'Lucas', N'Os dois têm a mesma quantidade', N'Não é possível saber', 'B', 2),

(@h3, N'Pedro tinha 5 bolinhas de gude e ganhou mais 4. Com quantas bolinhas ele ficou?',
 N'8', N'9', N'10', N'7', 'B', 3),

(@h4, N'Uma loja tinha 250 balas. Foram vendidas 40 balas. Com quantas balas a loja ficou?',
 N'210', N'290', N'220', N'200', 'A', 4),

(@h5, N'Calcule: 39 - 12 = ?',
 N'27', N'21', N'17', N'29', 'A', 5),

(@h6, N'No número 384, qual algarismo está na casa das centenas?',
 N'3', N'8', N'4', N'0', 'A', 6),

(@h7, N'Coloque em ordem do maior para o menor: 21, 45, 6, 33.',
 N'45, 33, 21, 6', N'6, 21, 33, 45', N'45, 6, 21, 33', N'21, 33, 45, 6', 'A', 7),

(@h8, N'Uma caixa tinha 50 lápis. Foram usados 12 lápis e depois compraram mais 8. Com quantos lápis a caixa ficou?',
 N'46', N'54', N'38', N'70', 'A', 8);
GO

-- ============================================================
-- 5º ANO EF - LÍNGUA PORTUGUESA (níveis 2 a 9 — nível 1 já tinha 2)
-- ============================================================
DECLARE @h2 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N2');
DECLARE @h3 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N3');
DECLARE @h4 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N4');
DECLARE @h5 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N5');
DECLARE @h6 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N6');
DECLARE @h7 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N7');
DECLARE @h8 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N8');
DECLARE @h9 INT = (SELECT id FROM Habilidades WHERE codigo_bncc = 'EF05LP-N9');

INSERT INTO Questoes (habilidade_id, enunciado, alternativa_a, alternativa_b, alternativa_c, alternativa_d, resposta_correta, nivel_dificuldade)
VALUES
(@h2, N'Em um manual de montagem de brinquedo, a instrução "encaixe a peça A na peça B" tem como finalidade:',
 N'Decorar o brinquedo', N'Explicar como montar o brinquedo', N'Contar uma história sobre o brinquedo', N'Vender outro produto', 'B', 2),

(@h3, N'"Rafael não estudou para a prova. Por isso, tirou uma nota baixa." Qual é a consequência de Rafael não ter estudado?',
 N'Ele tirou uma nota baixa', N'Ele foi bem na prova', N'Ele faltou à escola', N'Ele ganhou um prêmio', 'A', 3),

(@h4, N'Em um conto sobre três porquinhos, quem é o personagem que tenta destruir as casas soprando com força?',
 N'O lobo', N'O porquinho mais novo', N'A casa de tijolos', N'O caçador', 'A', 4),

(@h5, N'"Acredito que esse é o filme mais emocionante do ano." Essa frase expressa:',
 N'Um fato comprovado', N'Uma opinião pessoal', N'Uma informação científica', N'Uma data histórica', 'B', 5),

(@h6, N'Um verbete de dicionário, ao explicar a palavra "fotossíntese", tem como principal finalidade:',
 N'Contar uma piada sobre plantas', N'Explicar o significado da palavra', N'Vender um produto de jardinagem', N'Descrever uma paisagem', 'B', 6),

(@h7, N'Charge: um aluno é desenhado dormindo em cima do livro, com o balão de fala "Estou super concentrado nos estudos!". O humor vem de:',
 N'Uma contradição entre a fala e o desenho', N'Uma explicação sobre sono', N'Uma receita culinária', N'Uma notícia esportiva', 'A', 7),

(@h8, N'Carta do leitor: "Achei a matéria sobre esportes muito bem escrita, mas senti falta de fotos dos jogos." Qual é a opinião do leitor sobre a matéria?',
 N'Não gostou de nada', N'Gostou, mas sentiu falta de algo', N'Achou perfeita sem ressalvas', N'Não leu a matéria', 'B', 8),

(@h9, N'Na fábula "O Leão e o Rato", o rato ajuda o leão a se libertar de uma rede. Qual é a lição (opinião implícita) dessa fábula?',
 N'Até quem parece pequeno pode ser útil', N'Leões são sempre fracos', N'Ratos são inúteis', N'A força resolve tudo', 'A', 9);
GO

-- ============================================================
-- 5º ANO EF - MATEMÁTICA
-- ============================================================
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
(@h1, N'Uma figura desenhada em malha quadriculada ocupa exatamente 20 quadradinhos inteiros. Qual é a área dessa figura, em quadradinhos?',
 N'18', N'20', N'22', N'24', 'B', 1),

(@h2, N'Bruno comprou um lanche de R$ 12,00 e um suco de R$ 4,50. Quanto ele gastou no total?',
 N'R$ 16,00', N'R$ 16,50', N'R$ 17,00', N'R$ 15,50', 'B', 2),

(@h3, N'Em uma malha quadriculada, um ponto está 5 casas à direita e 1 casa acima da origem. Quais são as coordenadas desse ponto?',
 N'(5, 1)', N'(1, 5)', N'(5, 5)', N'(1, 1)', 'A', 3),

(@h4, N'Um bolo foi dividido em 6 pedaços iguais. Que fração representa 2 pedaços desse bolo?',
 N'1/3', N'2/6', N'1/6', N'2/3', 'A', 4),

(@h5, N'Calcule: 203 - 87 = ?',
 N'116', N'126', N'106', N'124', 'A', 5),

(@h6, N'Em uma turma de 24 alunos, 25% foram escolhidos para a apresentação. Quantos alunos foram escolhidos?',
 N'4', N'6', N'8', N'12', 'B', 6),

(@h7, N'Um ciclista saiu de casa e pedalou 4 km para o sul e depois 2 km para o oeste. Em relação ao ponto de partida, o ciclista está localizado a:',
 N'Sudoeste do ponto de partida', N'Nordeste do ponto de partida', N'Exatamente no ponto de partida', N'Ao norte do ponto de partida', 'A', 7),

(@h8, N'Uma figura em formato de "T" desenhada em malha quadriculada pode ter sua área calculada:',
 N'Somando a área dos retângulos que a compõem', N'Multiplicando a altura por 3', N'Contando apenas os vértices', N'Não é possível calcular a área', 'A', 8),

(@h9, N'As frações 3/6 e 1/2 representam a mesma quantidade. Elas são chamadas de:',
 N'Frações impróprias', N'Frações equivalentes', N'Frações decimais', N'Frações negativas', 'B', 9),

(@h10, N'Um quadrilátero que tem lados opostos paralelos, todos os ângulos retos, mas com dois lados maiores que os outros dois é um:',
 N'Quadrado', N'Losango', N'Retângulo', N'Trapézio', 'C', 10);
GO

-- ============================================================
-- 9º ANO EF - LÍNGUA PORTUGUESA
-- ============================================================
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
(@h1, N'"A amostra apresentou desvio padrão inferior ao esperado pela hipótese nula." Esse trecho é típico de qual tipo de texto?',
 N'Uma crônica poética', N'Um texto científico', N'Um convite de casamento', N'Uma tirinha de humor', 'B', 1),

(@h2, N'Em uma crônica, o narrador comenta que "o silêncio da sala de espera era tão denso que dava para cortar com uma colher." Qual é o tom dessa crônica?',
 N'Irônico/bem-humorado', N'Puramente técnico', N'Publicitário', N'Jurídico', 'A', 2),

(@h3, N'Um verbete de enciclopédia sobre "fotossíntese" tem como finalidade principal:',
 N'Convencer o leitor a plantar árvores', N'Explicar de forma objetiva um conceito', N'Contar uma história sobre plantas', N'Vender um produto agrícola', 'B', 3),

(@h4, N'Em um debate sobre redes sociais, um aluno defende que "elas aproximam as pessoas", enquanto outro afirma que "elas isolam as pessoas". Essas falas representam:',
 N'A mesma opinião com outras palavras', N'Opiniões distintas sobre o mesmo tema', N'Um erro de digitação', N'Um fato comprovado cientificamente', 'B', 4),

(@h5, N'Reportagem: "Pesquisadores da universidade apontam queda na qualidade do sono de adolescentes. Alguns jovens, porém, dizem dormir bem mesmo usando o celular à noite." Qual trecho representa um argumento baseado em evidência, e não em opinião pessoal?',
 N'A fala dos pesquisadores', N'A fala de alguns jovens', N'Nenhum dos dois', N'Os dois igualmente', 'A', 5),

(@h6, N'Texto: "O silêncio da casa antiga foi quebrado por um estalo vindo do sótão. Renata sentiu o coração disparar." Isso é um exemplo de:',
 N'Um fato jornalístico', N'Um trecho narrativo com clímax de tensão', N'Uma opinião em carta do leitor', N'Um verbete de dicionário', 'B', 6),

(@h7, N'Tirinha: um personagem tenta tirar uma foto e, no quadro seguinte, aparece com a câmera ao contrário fotografando o próprio rosto. O efeito de humor vem de:',
 N'Uma coincidência sem sentido', N'Um erro cômico do próprio personagem', N'Uma explicação técnica sobre câmeras', N'Um erro de impressão', 'B', 7),

(@h8, N'Manual de instruções: "Recomenda-se o uso do produto sob supervisão de um adulto." Isso é:',
 N'Uma opinião pessoal do fabricante', N'Um dado estatístico', N'Uma instrução de segurança', N'Uma sugestão de decoração', 'C', 8);
GO

-- ============================================================
-- 9º ANO EF - MATEMÁTICA
-- ============================================================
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
(@h1, N'Qual dos números racionais abaixo é o menor?',
 N'0,32', N'0,3', N'0,309', N'0,4', 'B', 1),

(@h2, N'Uma barra de chocolate foi dividida em 10 pedaços e 4 foram comidos. Que fração da barra foi comida?',
 N'4/6', N'4/10', N'6/10', N'10/4', 'B', 2),

(@h3, N'Calcule: (-12) - 5 + (-3) = ?',
 N'-20', N'-4', N'10', N'20', 'A', 3),

(@h4, N'O ponto (-3, 5) está localizado em qual quadrante do plano cartesiano?',
 N'1º quadrante', N'2º quadrante', N'3º quadrante', N'4º quadrante', 'B', 4),

(@h5, N'Um número somado a 12 é igual a 30. Qual é esse número?',
 N'42', N'18', N'20', N'8', 'B', 5),

(@h6, N'Um triângulo retângulo tem catetos de 6 cm e 8 cm. Qual é a medida da hipotenusa?',
 N'10 cm', N'12 cm', N'14 cm', N'16 cm', 'A', 6),

(@h7, N'Resolva a equação: x² - 7x + 10 = 0. Quais são as raízes?',
 N'2 e 5', N'1 e 10', N'-2 e -5', N'0 e 7', 'A', 7),

(@h8, N'Se 4 pintores pintam uma casa em 9 dias, quantos dias 6 pintores levariam para pintar a mesma casa, no mesmo ritmo?',
 N'6 dias', N'9 dias', N'12 dias', N'13,5 dias', 'A', 8),

(@h9, N'Qual é a soma dos ângulos internos de um octógono (polígono de 8 lados)?',
 N'720°', N'900°', N'1080°', N'1260°', 'C', 9);
GO

-- ============================================================
-- 3ª SÉRIE EM - LÍNGUA PORTUGUESA
-- ============================================================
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
(@h1, N'Em um mito, um herói desafia os deuses e é castigado eternamente por isso. Essa estrutura de "transgressão e castigo" é uma característica típica de:',
 N'Mitos e lendas', N'Bulas de remédio', N'Manuais técnicos', N'Notícias policiais', 'A', 1),

(@h2, N'Uma música e um cartaz de campanha podem compartilhar a mesma ideia de "cuidar do meio ambiente", mesmo usando linguagens diferentes (sonora e visual). Isso mostra que:',
 N'Só músicas têm mensagens', N'Gêneros diferentes podem expressar a mesma ideia por meios distintos', N'Cartazes nunca têm mensagem', N'Gêneros diferentes nunca se relacionam', 'B', 2),

(@h3, N'Em um artigo de opinião sobre trabalho remoto, a expressão "home office" apareceria, tipicamente, em qual contexto?',
 N'Um termo técnico/estrangeirismo já incorporado ao vocabulário cotidiano', N'Um dado estatístico oficial em latim', N'Uma norma jurídica antiga', N'Um verbete arcaico', 'A', 3),

(@h4, N'Em um conto, um personagem covarde é chamado de "o mais corajoso da vila" logo após fugir de um pequeno cachorro. Esse recurso é:',
 N'Uma descrição literal', N'Uma ironia', N'Uma informação factual', N'Uma didascália', 'B', 4),

(@h5, N'Um resumo de um ensaio filosófico tem como função principal:',
 N'Reproduzir o texto original palavra por palavra', N'Apresentar as ideias centrais de forma condensada', N'Substituir a leitura completa com opinião pessoal', N'Criticar duramente o autor', 'B', 5),

(@h6, N'Em um poema, a repetição do som "ão" em "coração, emoção, ilusão" é um recurso sonoro chamado:',
 N'Aliteração', N'Rima', N'Metáfora', N'Elipse', 'B', 6),

(@h7, N'Um texto complexo apresenta duas teses opostas sobre trabalho remoto, com dados e citações de especialistas para cada lado. Para identificar a ideia central de cada bloco argumentativo, o leitor deve:',
 N'Ler apenas a conclusão', N'Identificar a tese defendida e os argumentos que a sustentam em cada bloco', N'Ignorar os dados apresentados', N'Escolher aleatoriamente um lado', 'B', 7),

(@h8, N'Na frase "Caso chova, o evento será cancelado", o uso do modo verbal indica:',
 N'Uma certeza absoluta', N'Uma condição/hipótese', N'Uma ordem direta', N'Um fato já ocorrido', 'B', 8);
GO

-- ============================================================
-- 3ª SÉRIE EM - MATEMÁTICA
-- ============================================================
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
(@h1, N'Uma tabela mostra que o preço de um produto caiu de R$ 80,00 para R$ 60,00. Qual foi a variação percentual de queda?',
 N'20%', N'25%', N'30%', N'15%', 'B', 1),

(@h2, N'O gráfico de uma função corta o eixo x nos pontos (-2, 0) e (5, 0). Quais são os zeros dessa função?',
 N'-2 e 5', N'2 e -5', N'0 e -2', N'0 e 5', 'A', 2),

(@h3, N'A função f(x) = -x² + 6x tem valor máximo em qual ponto do eixo x?',
 N'x = 2', N'x = 3', N'x = 6', N'x = -3', 'B', 3),

(@h4, N'Uma função linear passa pelos pontos (0, 1) e (2, 9). Qual é a lei dessa função?',
 N'f(x) = 4x + 1', N'f(x) = x + 1', N'f(x) = 2x + 1', N'f(x) = 9x', 'A', 4),

(@h5, N'Em um baralho de 52 cartas, qual é a probabilidade de tirar uma dama OU uma carta de ouros (considerando que a dama de ouros conta uma vez só)?',
 N'16/52', N'17/52', N'4/52', N'13/52', 'B', 5),

(@h6, N'A função f(x) = x² - 16 tem seus zeros em:',
 N'x = 4 e x = -4', N'x = 16 e x = -16', N'x = 0 e x = 16', N'x = 4 apenas', 'A', 6),

(@h7, N'Em um triângulo retângulo, o ângulo de 60° tem cateto adjacente de 5 cm. Sabendo que cos(60°) = 0,5, qual é a medida da hipotenusa?',
 N'10 cm', N'5 cm', N'2,5 cm', N'15 cm', 'A', 7),

(@h8, N'Um cilindro tem raio 2 cm e altura 15 cm. Qual é o seu volume, aproximadamente (use π ≈ 3,14)?',
 N'188,4 cm³', N'94,2 cm³', N'282,6 cm³', N'30 cm³', 'A', 8),

(@h9, N'Uma circunferência tem centro (-1, 4) e raio 3. Qual é a equação dessa circunferência?',
 N'(x+1)² + (y-4)² = 9', N'(x-1)² + (y+4)² = 3', N'(x+1)² + (y-4)² = 3', N'x² + y² = 9', 'A', 9),

(@h10, N'Ao resolver um sistema de 3 equações lineares pela forma matricial, a solução do sistema corresponde a:',
 N'O vetor de incógnitas que satisfaz a equação matricial', N'Apenas o determinante da matriz', N'A soma dos coeficientes', N'O maior coeficiente da matriz', 'A', 10);
GO

PRINT 'Reforço aplicado: 2ª questão adicionada em cada nível das 8 combinações etapa/matéria.';
