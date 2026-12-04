USE db_entre_panelas_2026;
#drop database db_entre_panelas_2026;

#SHOW TABLES;

#SELECT * FROM tbl_status;

INSERT INTO tbl_usuario (
id, nome, username, email, senha, data_nascimento,
descricao, banner_url, foto_perfil, email_verificado
) VALUES
(
4,
'Camila Mendes',
'camila_doceira',
'camila.mendes@entrepanelas.com',
'$2b$10$iWRmgZ7SAi3cUGEv2Y806OztrkFpvNeEZM9lI0F6OrCOHu3.Gj1Sy',
'1999-03-18',
'Confeiteira nas horas vagas e apaixonada por cafés da manhã especiais.',
'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=1600',
'https://randomuser.me/api/portraits/women/0.jpg',
TRUE
),
(
5,
'Rafael Costa',
'rafael_churras',
'rafael.costa@entrepanelas.com',
'$2b$10$iWRmgZ7SAi3cUGEv2Y806OztrkFpvNeEZM9lI0F6OrCOHu3.Gj1Sy',
'1997-11-05',
'Fã de carnes na brasa, hambúrguer artesanal e almoços em família.',
'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600',
'https://randomuser.me/api/portraits/men/0.jpg',
TRUE
),
(
6,
'Juliana Rocha',
'juliana_fit',
'juliana.rocha@entrepanelas.com',
'$2b$10$iWRmgZ7SAi3cUGEv2Y806OztrkFpvNeEZM9lI0F6OrCOHu3.Gj1Sy',
'2002-07-29',
'Receitas leves, saladas criativas e praticidade para a rotina.',
'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1600',
'https://randomuser.me/api/portraits/women/1.jpg',
TRUE
),
(
7,
'Thiago Almeida',
'thiago_massas',
'thiago.almeida@entrepanelas.com',
'$2b$10$iWRmgZ7SAi3cUGEv2Y806OztrkFpvNeEZM9lI0F6OrCOHu3.Gj1Sy',
'1998-01-12',
'Explorando massas, risotos e jantares descomplicados.',
'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1600',
'https://randomuser.me/api/portraits/men/1.jpg',
TRUE
),
(
8,
'Beatriz Lima',
'beatriz_veggie',
'beatriz.lima@entrepanelas.com',
'$2b$10$iWRmgZ7SAi3cUGEv2Y806OztrkFpvNeEZM9lI0F6OrCOHu3.Gj1Sy',
'2001-08-10',
'Culinária vegetariana, caldos quentinhos e comida com afeto.',
'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=1600',
'https://randomuser.me/api/portraits/women/2.jpg',
TRUE
);

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal)
VALUES (
'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=800',
'Confeitaria Descomplicada',
'https://images.unsplash.com/photo-1486427944299-d1955d23e34d?w=1600',
'Sobremesas práticas, chocolates e doces para qualquer ocasião.',
2
);
SET @com_camila_1 = LAST_INSERT_ID();

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal)
VALUES (
'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?w=800',
'Mesa de Café da Manhã',
'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=1600',
'Ideias de pães, panquecas e acompanhamentos para começar bem o dia.',
12
);
SET @com_camila_2 = LAST_INSERT_ID();

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal)
VALUES (
'https://images.unsplash.com/photo-1529193591184-b1d58069ecdd?w=800',
'Mestres da Brasa',
'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600',
'Cortes, pontos da carne, acompanhamentos e dicas de churrasco.',
6
);
SET @com_rafael_1 = LAST_INSERT_ID();

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal)
VALUES (
'https://images.unsplash.com/photo-1544025162-d76694265947?w=800',
'Carnes e Lanches Artesanais',
'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=1600',
'Hambúrgueres, assados e receitas caprichadas com carnes.',
4
);
SET @com_rafael_2 = LAST_INSERT_ID();

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal)
VALUES (
'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800',
'Rotina Leve e Saudável',
'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1600',
'Pratos equilibrados, bebidas naturais e lanches nutritivos.',
9
);
SET @com_juliana_1 = LAST_INSERT_ID();

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal)
VALUES (
'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=800',
'Saladas Criativas',
'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1600',
'Combinações de folhas, molhos caseiros e proteínas para refeições completas.',
9
);
SET @com_juliana_2 = LAST_INSERT_ID();

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal)
VALUES (
'https://images.unsplash.com/photo-1551183053-bf91a1d81141?w=800',
'Amantes de Massas e Risotos',
'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1600',
'Molhos clássicos, massas frescas e risotos cremosos.',
3
);
SET @com_thiago_1 = LAST_INSERT_ID();

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal)
VALUES (
'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=800',
'Jantar Rápido da Semana',
'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600',
'Receitas práticas para preparar em menos de 40 minutos à noite.',
16
);
SET @com_thiago_2 = LAST_INSERT_ID();

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal)
VALUES (
'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=800',
'Caldos e Sopas Aconchegantes',
'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600',
'Cremes, caldos e sopas nutritivas para dias frios ou jantares leves.',
13
);
SET @com_beatriz_1 = LAST_INSERT_ID();

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal)
VALUES (
'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800',
'Cozinha Veggie do Dia a Dia',
'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=1600',
'Pratos vegetarianos saborosos, criativos e acessíveis.',
10
);
SET @com_beatriz_2 = LAST_INSERT_ID();

INSERT INTO tbl_comunidade_usuario (id_comunidade, id_usuario, eh_criador) VALUES
(@com_camila_1, 4, TRUE),
(@com_camila_2, 4, TRUE),
(@com_rafael_1, 5, TRUE),
(@com_rafael_2, 5, TRUE),
(@com_juliana_1, 6, TRUE),
(@com_juliana_2, 6, TRUE),
(@com_thiago_1, 7, TRUE),
(@com_thiago_2, 7, TRUE),
(@com_beatriz_1, 8, TRUE),
(@com_beatriz_2, 8, TRUE);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Panqueca americana fofinha', 'Massa leve e dourada para servir com mel ou frutas no café da manhã.', '00:25:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 1, 1, 4, 4);
SET @rec_camila_1 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '200', @rec_camila_1, 1),
('Leite', '240', @rec_camila_1, 3),
('Ovo', '1', @rec_camila_1, 5),
('Açúcar', '30', @rec_camila_1, 1),
('Fermento químico', '10', @rec_camila_1, 1);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture os ingredientes secos em uma tigela.', 1, @rec_camila_1),
('Acrescente o ovo e o leite, mexendo até obter uma massa homogênea.', 2, @rec_camila_1),
('Doure pequenas conchas da massa em frigideira untada dos dois lados.', 3, @rec_camila_1);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_camila_1);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_camila_1, 2), (@rec_camila_1, 4);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_camila_2, @rec_camila_1);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Mousse de chocolate meio amargo', 'Sobremesa aerada e intensa feita com apenas três ingredientes.', '00:20:00', 'https://images.unsplash.com/photo-1541783245831-57d6fb0926d3?w=1200', NULL, 2, 1, 6, 4);
SET @rec_camila_2 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Chocolate amargo', '200', @rec_camila_2, 1),
('Creme de leite', '200', @rec_camila_2, 1),
('Ovo', '3', @rec_camila_2, 5);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Derreta o chocolate em banho-maria e misture com o creme de leite.', 1, @rec_camila_2),
('Bata as claras em neve firme e incorpore delicadamente ao creme.', 2, @rec_camila_2),
('Leve à geladeira por pelo menos 3 horas antes de servir.', 3, @rec_camila_2);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_camila_2);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_camila_2, 4), (@rec_camila_2, 31);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_camila_1, @rec_camila_2);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Chocolate quente cremoso', 'Bebida encorpada com toque de canela para dias mais frescos.', '00:15:00', 'https://images.unsplash.com/photo-1542990253-0d0f5be5f0ed?w=1200', NULL, 1, 1, 2, 4);
SET @rec_camila_3 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Leite integral', '400', @rec_camila_3, 3),
('Chocolate em pó', '40', @rec_camila_3, 1),
('Amido de milho', '10', @rec_camila_3, 1),
('Canela em pó', '2', @rec_camila_3, 1);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Dissolva o amido e o chocolate em pó no leite frio.', 1, @rec_camila_3),
('Leve ao fogo médio mexendo sempre até engrossar.', 2, @rec_camila_3),
('Finalize com canela em pó por cima e sirva quente.', 3, @rec_camila_3);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (8, @rec_camila_3);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_camila_3, 2), (@rec_camila_3, 4);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Fraldinha na manteiga de alho', 'Corte suculento selado e finalizado com manteiga temperada.', '00:45:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 3, 2, 4, 5);
SET @rec_rafael_1 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Carne bovina', '1', @rec_rafael_1, 2),
('Manteiga', '50', @rec_rafael_1, 1),
('Alho', '4', @rec_rafael_1, 5),
('Sal grosso', '20', @rec_rafael_1, 1),
('Salsinha', '10', @rec_rafael_1, 1);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere a fraldinha com sal grosso e leve à grelha ou frigideira bem quente.', 1, @rec_rafael_1),
('Misture a manteiga amolecida com o alho picado e a salsinha.', 2, @rec_rafael_1),
('Retire a carne no ponto desejado, espalhe a manteiga por cima e fatie.', 3, @rec_rafael_1);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_rafael_1);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_rafael_1, 7), (@rec_rafael_1, 20);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_rafael_1, @rec_rafael_1);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Hambúrguer artesanal suculento', 'Blend caseiro selado na chapa com queijo derretido no pão brioche.', '00:30:00', 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=1200', NULL, 2, 1, 2, 5);
SET @rec_rafael_2 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Acém', '360', @rec_rafael_2, 1),
('Pão de hambúrguer', '2', @rec_rafael_2, 5),
('Queijo prato', '60', @rec_rafael_2, 1),
('Sal', '5', @rec_rafael_2, 1),
('Pimenta-do-reino', '2', @rec_rafael_2, 1);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Modele dois discos de 180g sem apertar demais a carne.', 1, @rec_rafael_2),
('Tempere com sal e pimenta na hora de levar à chapa bem quente.', 2, @rec_rafael_2),
('Vire, coloque o queijo para derreter e monte no pão selado na manteiga.', 3, @rec_rafael_2);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_rafael_2);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_rafael_2, 5), (@rec_rafael_2, 7);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_rafael_2, @rec_rafael_2);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Escondidinho de carne seca', 'Purê cremoso de mandioca gratinado com recheio bem temperado.', '01:00:00', 'https://images.unsplash.com/photo-1574484284002-952d92456975?w=1200', NULL, 2, 2, 6, 5);
SET @rec_rafael_3 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Carne seca', '500', @rec_rafael_3, 1),
('Mandioca', '800', @rec_rafael_3, 1),
('Requeijão', '200', @rec_rafael_3, 1),
('Cebola', '1', @rec_rafael_3, 5),
('Parmesão', '50', @rec_rafael_3, 1);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe e desfie a carne seca já dessalgada, refogando com cebola.', 1, @rec_rafael_3),
('Cozinhe a mandioca e amasse com requeijão até formar um purê liso.', 2, @rec_rafael_3),
('Monte camadas em um refratário, cubra com parmesão e leve para gratinar.', 3, @rec_rafael_3);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_rafael_3);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_rafael_3, 1), (@rec_rafael_3, 23);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Salada Caesar com frango grelhado', 'Folhas crocantes, tiras de frango douradas e molho cremoso.', '00:25:00', 'https://images.unsplash.com/photo-1550304943-4f24f54ddde9?w=1200', NULL, 2, 1, 2, 6);
SET @rec_juliana_1 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Alface', '1', @rec_juliana_1, 5),
('Peito de frango', '250', @rec_juliana_1, 1),
('Iogurte natural', '100', @rec_juliana_1, 1),
('Parmesão', '30', @rec_juliana_1, 1),
('Limão', '1', @rec_juliana_1, 5);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Grelhe o peito de frango temperado e corte em tiras.', 1, @rec_juliana_1),
('Misture o iogurte, suco de limão e metade do parmesão para o molho.', 2, @rec_juliana_1),
('Disponha a alface rasgada, o frango, o molho e finalize com parmesão.', 3, @rec_juliana_1);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_juliana_1);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_juliana_1, 12), (@rec_juliana_1, 15);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_juliana_2, @rec_juliana_1);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Crepioca proteica de queijo', 'Opção rápida e nutritiva para o café da manhã ou pós-treino.', '00:10:00', 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?w=1200', NULL, 1, 1, 1, 6);
SET @rec_juliana_3 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Ovo', '1', @rec_juliana_3, 5),
('Tapioca', '30', @rec_juliana_3, 1),
('Queijo minas', '40', @rec_juliana_3, 1),
('Orégano', '2', @rec_juliana_3, 1);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata o ovo com a goma de tapioca e uma pitada de sal.', 1, @rec_juliana_3),
('Despeje em frigideira antiaderente aquecida e doure os dois lados.', 2, @rec_juliana_3),
('Recheie com queijo minas e orégano, dobre e sirva.', 3, @rec_juliana_3);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_juliana_3);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_juliana_3, 13), (@rec_juliana_3, 15);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Espaguete ao molho carbonara', 'Massa clássica italiana com emulsão cremosa de gemas, queijo e bacon.', '00:25:00', 'https://images.unsplash.com/photo-1612874742237-6526221588e3?w=1200', NULL, 2, 2, 2, 7);
SET @rec_thiago_1 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Espaguete', '250', @rec_thiago_1, 1),
('Bacon', '120', @rec_thiago_1, 1),
('Ovo', '2', @rec_thiago_1, 5),
('Parmesão', '60', @rec_thiago_1, 1),
('Pimenta-do-reino', '3', @rec_thiago_1, 1);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe o espaguete em água fervente com sal até ficar al dente.', 1, @rec_thiago_1),
('Doure o bacon picado em uma frigideira e reserve.', 2, @rec_thiago_1),
('Misture os ovos com parmesão e pimenta, junte a massa quente fora do fogo e emulsione com água do cozimento.', 3, @rec_thiago_1);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_thiago_1);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_thiago_1, 6), (@rec_thiago_1, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_thiago_1, @rec_thiago_1);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Risoto cremoso de cogumelos', 'Arroz arbóreo cozido lentamente com cogumelos frescos e parmesão.', '00:40:00', 'https://images.unsplash.com/photo-1476124369491-e7addf5db371?w=1200', NULL, 3, 2, 4, 7);
SET @rec_thiago_2 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Arroz arbóreo', '300', @rec_thiago_2, 1),
('Cogumelo', '200', @rec_thiago_2, 1),
('Caldo de legumes', '1', @rec_thiago_2, 4),
('Manteiga', '40', @rec_thiago_2, 1),
('Parmesão', '80', @rec_thiago_2, 1);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Salteie os cogumelos fatiados na manteiga e reserve.', 1, @rec_thiago_2),
('Refogue o arroz arbóreo e adicione o caldo quente aos poucos, mexendo sempre.', 2, @rec_thiago_2),
('Quando o grão estiver al dente, incorpore os cogumelos, manteiga gelada e parmesão.', 3, @rec_thiago_2);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_thiago_2);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_thiago_2, 10), (@rec_thiago_2, 24);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Caldo verde cremoso de batata', 'Versão vegetariana aveludada com couve fatiada bem fininha.', '00:35:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 1, 1, 4, 8);
SET @rec_beatriz_1 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Batata', '600', @rec_beatriz_1, 1),
('Couve-manteiga', '150', @rec_beatriz_1, 1),
('Cebola', '1', @rec_beatriz_1, 5),
('Alho', '2', @rec_beatriz_1, 5),
('Azeite', '20', @rec_beatriz_1, 3);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue a cebola e o alho no azeite e cozinhe as batatas em água com sal.', 1, @rec_beatriz_1),
('Bata as batatas cozidas com o caldo no liquidificador até ficar cremoso.', 2, @rec_beatriz_1),
('Volte à panela, junte a couve fatiada fina e cozinhe por 3 minutos.', 3, @rec_beatriz_1);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_beatriz_1);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_beatriz_1, 11), (@rec_beatriz_1, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_beatriz_1, @rec_beatriz_1);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Wrap integral de grão-de-bico', 'Lanche prático com pasta temperada de grão-de-bico e vegetais crocantes.', '00:20:00', 'https://images.unsplash.com/photo-1626700051175-6818013e1d4f?w=1200', NULL, 1, 1, 2, 8);
SET @rec_beatriz_2 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Grão-de-bico', '200', @rec_beatriz_2, 1),
('Cenoura', '1', @rec_beatriz_2, 5),
('Rúcula', '50', @rec_beatriz_2, 1),
('Azeite', '15', @rec_beatriz_2, 3),
('Limão', '1', @rec_beatriz_2, 5);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Amasse o grão-de-bico cozido com azeite, suco de limão e sal.', 1, @rec_beatriz_2),
('Espalhe a pasta sobre a massa de wrap e adicione cenoura ralada e rúcula.', 2, @rec_beatriz_2),
('Enrole firme, corte ao meio e sirva.', 3, @rec_beatriz_2);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_beatriz_2);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_beatriz_2, 10), (@rec_beatriz_2, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_beatriz_2, @rec_beatriz_2);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Bolo integral de banana com aveia', 'Bolo fofinho adoçado naturalmente com bananas maduras e canela.', '00:45:00', 'https://images.unsplash.com/photo-1605286978633-2dec93ff88a2?w=1200', NULL, 1, 1, 8, 8);
SET @rec_beatriz_3 = LAST_INSERT_ID();

INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Banana-nanica', '4', @rec_beatriz_3, 5),
('Aveia', '200', @rec_beatriz_3, 1),
('Ovo', '3', @rec_beatriz_3, 5),
('Óleo de coco', '50', @rec_beatriz_3, 3),
('Fermento químico', '15', @rec_beatriz_3, 1);

INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata no liquidificador as bananas, os ovos e o óleo de coco.', 1, @rec_beatriz_3),
('Transfira para uma tigela e misture a aveia e o fermento.', 2, @rec_beatriz_3),
('Asse em forma untada a 180°C por cerca de 35 minutos.', 3, @rec_beatriz_3);

INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_beatriz_3);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_beatriz_3, 4), (@rec_beatriz_3, 12);

INSERT INTO tbl_comentario (comentario, id_receita, id_usuario) VALUES
('Fiz esse hambúrguer no fim de semana e o ponto da carne ficou perfeito!', @rec_rafael_2, 4),
('Adorei que não vai açúcar refinado, ficou super fofinho com café.', @rec_beatriz_3, 4);

INSERT INTO tbl_comentario (comentario, id_receita, id_usuario) VALUES
('Receita rápida e com textura incrível, sucesso aqui em casa!', @rec_camila_2, 5),
('O segredo da água do cozimento fez toda a diferença no molho.', @rec_thiago_1, 5);

INSERT INTO tbl_comentario (comentario, id_receita, id_usuario) VALUES
('Leve, nutritivo e perfeito para os dias mais frios. Amei!', @rec_beatriz_1, 6),
('A manteiga de alho deixou a carne muito saborosa.', @rec_rafael_1, 6);

INSERT INTO tbl_comentario (comentario, id_receita, id_usuario) VALUES
('Esse molho de iogurte deixou a salada bem leve e refrescante.', @rec_juliana_1, 7),
('Massa muito prática e fofinha, já salvei para fazer no domingo.', @rec_camila_1, 7);

INSERT INTO tbl_comentario (comentario, id_receita, id_usuario) VALUES
('Ficou super cremoso! Usei cogumelos frescos e deu um sabor incrível.', @rec_thiago_2, 8);

-- ============================================================================
-- EXPANSAO DOS DADOS DE TESTE - ENTRE PANELAS
-- Bloco adicional: os comandos anteriores foram preservados integralmente.
-- Senha dos 50 usuarios adicionados: EntrePanelas@2026
-- Unidades utilizadas: 1=g, 2=kg, 3=ml, 4=L, 5=un (cadastro original).
-- ============================================================================

START TRANSACTION;

INSERT INTO tbl_catalogo_ingredientes (ingrediente)
SELECT novos.ingrediente FROM (
    SELECT 'canela em pau' AS ingrediente UNION ALL
    SELECT 'croutons' UNION ALL
    SELECT 'curry' UNION ALL
    SELECT 'feijão fradinho' UNION ALL
    SELECT 'goiabada' UNION ALL
    SELECT 'queijo coalho'
) AS novos
WHERE NOT EXISTS (
    SELECT 1 FROM tbl_catalogo_ingredientes atual
    WHERE LOWER(atual.ingrediente) = LOWER(novos.ingrediente)
);

INSERT INTO tbl_usuario (nome, username, email, senha, data_nascimento, descricao, banner_url, foto_perfil, email_verificado) VALUES
('Ana Clara Souza', 'ep_usuario_001', 'usuario001@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1989-02-02', 'Cozinha simples, receitas de família e boas ideias para o almoço.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/women/3.jpg', TRUE),
('Bruno Martins', 'ep_usuario_002', 'usuario002@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1990-03-03', 'Gosto de testar massas, molhos e combinações diferentes.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/men/2.jpg', TRUE),
('Larissa Oliveira', 'ep_usuario_003', 'usuario003@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1991-04-04', 'Compartilho doces, bolos e sobremesas para dividir com amigos.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/women/4.jpg', TRUE),
('Pedro Henrique Lima', 'ep_usuario_004', 'usuario004@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1992-05-05', 'Churrasco, pratos caseiros e receitas para o fim de semana.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/men/3.jpg', TRUE),
('Mariana Costa', 'ep_usuario_005', 'usuario005@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1993-06-06', 'Receitas práticas, saladas e refeições para a rotina.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/women/5.jpg', TRUE),
('Gabriel Ferreira', 'ep_usuario_006', 'usuario006@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1994-07-07', 'Curioso por culinárias do mundo e temperos aromáticos.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/men/4.jpg', TRUE),
('Beatriz Almeida', 'ep_usuario_007', 'usuario007@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1995-08-08', 'Pães, cafés da manhã e preparos feitos com carinho.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/women/6.jpg', TRUE),
('Lucas Rodrigues', 'ep_usuario_008', 'usuario008@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1996-09-09', 'Comida brasileira, arroz soltinho e acompanhamentos.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/men/5.jpg', TRUE),
('Isabela Santos', 'ep_usuario_009', 'usuario009@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1997-10-10', 'Doces fáceis e sobremesas para todas as ocasiões.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/women/7.jpg', TRUE),
('Rafael Nogueira', 'ep_usuario_010', 'usuario010@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1998-11-11', 'Gosto de preparar pratos com frango, legumes e ervas.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/men/6.jpg', TRUE),
('Camila Ribeiro', 'ep_usuario_011', 'usuario011@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1999-12-12', 'Culinária vegetariana e aproveitamento de ingredientes.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/women/8.jpg', TRUE),
('Enzo Carvalho', 'ep_usuario_012', 'usuario012@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2000-01-13', 'Massas frescas, risotos e molhos feitos em casa.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/men/7.jpg', TRUE),
('Sofia Gomes', 'ep_usuario_013', 'usuario013@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2001-02-14', 'Lanches rápidos e ideias para receber visitas.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/women/9.jpg', TRUE),
('Matheus Barbosa', 'ep_usuario_014', 'usuario014@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2002-03-15', 'Receitas econômicas e refeições para compartilhar.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/men/8.jpg', TRUE),
('Julia Fernandes', 'ep_usuario_015', 'usuario015@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2003-04-16', 'Bolos, biscoitos e confeitaria caseira.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/women/10.jpg', TRUE),
('Thiago Rocha', 'ep_usuario_016', 'usuario016@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2004-05-17', 'Peixes, frutos do mar e pratos leves.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/men/9.jpg', TRUE),
('Manuela Dias', 'ep_usuario_017', 'usuario017@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1988-06-18', 'Comida afetiva, sopas e caldos.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/women/11.jpg', TRUE),
('Gustavo Teixeira', 'ep_usuario_018', 'usuario018@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1989-07-19', 'Grelhados, carnes e acompanhamentos variados.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/men/10.jpg', TRUE),
('Valentina Moreira', 'ep_usuario_019', 'usuario019@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1990-08-20', 'Saladas coloridas e refeições equilibradas.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/women/12.jpg', TRUE),
('Felipe Mendes', 'ep_usuario_020', 'usuario020@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1991-09-21', 'Culinária prática para quem tem pouco tempo.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/men/11.jpg', TRUE),
('Helena Freitas', 'ep_usuario_021', 'usuario021@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1992-10-22', 'Pães artesanais, fermentação e massas assadas.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/women/13.jpg', TRUE),
('Caio Cardoso', 'ep_usuario_022', 'usuario022@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1993-11-23', 'Receitas de família e pratos tradicionais.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/men/12.jpg', TRUE),
('Lívia Correia', 'ep_usuario_023', 'usuario023@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1994-12-24', 'Sobremesas com frutas e ingredientes simples.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/women/14.jpg', TRUE),
('João Pedro Batista', 'ep_usuario_024', 'usuario024@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1995-01-25', 'Cozinha do dia a dia e preparo em uma panela.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/men/13.jpg', TRUE),
('Laura Monteiro', 'ep_usuario_025', 'usuario025@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1996-02-26', 'Receitas sem carne e combinações criativas.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/women/15.jpg', TRUE),
('Vitor Azevedo', 'ep_usuario_026', 'usuario026@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1997-03-27', 'Hambúrgueres, sanduíches e petiscos.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/men/14.jpg', TRUE),
('Nicole Moraes', 'ep_usuario_027', 'usuario027@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1998-04-01', 'Bebidas naturais e cafés especiais.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/women/16.jpg', TRUE),
('Samuel Pinto', 'ep_usuario_028', 'usuario028@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1999-05-02', 'Pratos assados e refeições para reunir a família.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/men/15.jpg', TRUE),
('Giovanna Lopes', 'ep_usuario_029', 'usuario029@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2000-06-03', 'Massas, tortas e preparos de forno.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/women/17.jpg', TRUE),
('Andréia Campos', 'ep_usuario_030', 'usuario030@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2001-07-04', 'Receitas regionais e ingredientes brasileiros.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/women/18.jpg', TRUE),
('Davi Cunha', 'ep_usuario_031', 'usuario031@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2002-08-05', 'Culinária asiática e pratos com legumes.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/men/16.jpg', TRUE),
('Melissa Vieira', 'ep_usuario_032', 'usuario032@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2003-09-06', 'Café da manhã, panquecas e preparos rápidos.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/women/19.jpg', TRUE),
('Henrique Melo', 'ep_usuario_033', 'usuario033@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2004-10-07', 'Cozinha de aproveitamento e receitas econômicas.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/men/17.jpg', TRUE),
('Clara Duarte', 'ep_usuario_034', 'usuario034@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1988-11-08', 'Doces, geleias e sobremesas geladas.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/women/20.jpg', TRUE),
('Leonardo Reis', 'ep_usuario_035', 'usuario035@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1989-12-09', 'Carnes assadas e temperos caseiros.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/men/18.jpg', TRUE),
('Yasmin Castro', 'ep_usuario_036', 'usuario036@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1990-01-10', 'Pratos vegetarianos e saladas completas.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/women/21.jpg', TRUE),
('Murilo Farias', 'ep_usuario_037', 'usuario037@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1991-02-11', 'Pizzas, focaccias e pães salgados.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/men/19.jpg', TRUE),
('Alice Peixoto', 'ep_usuario_038', 'usuario038@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1992-03-12', 'Receitas para crianças e lanches feitos em casa.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/women/22.jpg', TRUE),
('Eduardo Pires', 'ep_usuario_039', 'usuario039@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1993-04-13', 'Caldos, sopas e refeições para dias frios.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/men/20.jpg', TRUE),
('Isadora Machado', 'ep_usuario_040', 'usuario040@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1994-05-14', 'Culinária mediterrânea e pratos com azeite.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/women/23.jpg', TRUE),
('Pietro Andrade', 'ep_usuario_041', 'usuario041@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1995-06-15', 'Receitas rápidas para almoço e jantar.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/men/21.jpg', TRUE),
('Cecília Ramos', 'ep_usuario_042', 'usuario042@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1996-07-16', 'Bolos simples, biscoitos e sobremesas.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/women/24.jpg', TRUE),
('Daniela Batista', 'ep_usuario_043', 'usuario043@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1997-08-17', 'Pratos com grãos, leguminosas e verduras.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/women/25.jpg', TRUE),
('Arthur Xavier', 'ep_usuario_044', 'usuario044@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1998-09-18', 'Grelhados, molhos e acompanhamentos.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/men/22.jpg', TRUE),
('Esther Martins', 'ep_usuario_045', 'usuario045@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1999-10-19', 'Tortas doces e salgadas.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/women/26.jpg', TRUE),
('Bernardo Nunes', 'ep_usuario_046', 'usuario046@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2000-11-20', 'Comida caseira e receitas para congelar.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://randomuser.me/api/portraits/men/23.jpg', TRUE),
('Rebeca Tavares', 'ep_usuario_047', 'usuario047@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2001-12-21', 'Bebidas refrescantes e receitas com frutas.', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'https://randomuser.me/api/portraits/women/27.jpg', TRUE),
('Otávio Brito', 'ep_usuario_048', 'usuario048@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2002-01-22', 'Preparos tradicionais e comida de panela.', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'https://randomuser.me/api/portraits/men/24.jpg', TRUE),
('Amanda Siqueira', 'ep_usuario_049', 'usuario049@teste.entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '2003-02-23', 'Lanches, pastas e petiscos para compartilhar.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1600', 'https://randomuser.me/api/portraits/women/28.jpg', TRUE),
('Perfil Teste de Moderacao', 'teste_denuncia_ep', 'teste.denuncia@entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1998-06-15', 'CONTA FICTICIA DE TESTE: spam e propaganda repetitiva. Esta descricao foi criada para validar a moderacao de conteudo pelo Chefinho.', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1600', 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400', TRUE);

SET @usr_ep_01 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_001');
SET @usr_ep_02 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_002');
SET @usr_ep_03 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_003');
SET @usr_ep_04 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_004');
SET @usr_ep_05 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_005');
SET @usr_ep_06 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_006');
SET @usr_ep_07 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_007');
SET @usr_ep_08 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_008');
SET @usr_ep_09 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_009');
SET @usr_ep_10 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_010');
SET @usr_ep_11 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_011');
SET @usr_ep_12 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_012');
SET @usr_ep_13 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_013');
SET @usr_ep_14 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_014');
SET @usr_ep_15 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_015');
SET @usr_ep_16 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_016');
SET @usr_ep_17 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_017');
SET @usr_ep_18 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_018');
SET @usr_ep_19 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_019');
SET @usr_ep_20 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_020');
SET @usr_ep_21 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_021');
SET @usr_ep_22 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_022');
SET @usr_ep_23 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_023');
SET @usr_ep_24 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_024');
SET @usr_ep_25 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_025');
SET @usr_ep_26 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_026');
SET @usr_ep_27 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_027');
SET @usr_ep_28 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_028');
SET @usr_ep_29 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_029');
SET @usr_ep_30 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_030');
SET @usr_ep_31 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_031');
SET @usr_ep_32 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_032');
SET @usr_ep_33 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_033');
SET @usr_ep_34 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_034');
SET @usr_ep_35 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_035');
SET @usr_ep_36 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_036');
SET @usr_ep_37 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_037');
SET @usr_ep_38 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_038');
SET @usr_ep_39 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_039');
SET @usr_ep_40 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_040');
SET @usr_ep_41 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_041');
SET @usr_ep_42 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_042');
SET @usr_ep_43 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_043');
SET @usr_ep_44 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_044');
SET @usr_ep_45 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_045');
SET @usr_ep_46 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_046');
SET @usr_ep_47 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_047');
SET @usr_ep_48 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_048');
SET @usr_ep_49 = (SELECT id FROM tbl_usuario WHERE username = 'ep_usuario_049');
SET @usr_teste_denuncia = (SELECT id FROM tbl_usuario WHERE username = 'teste_denuncia_ep');

INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800', 'Café da Manhã Criativo', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'Ideias de cafés da manhã, panquecas, pães e bebidas para começar o dia.', 1);
SET @com_ep_01 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800', 'Panelas Brasileiras', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'Pratos tradicionais brasileiros, acompanhamentos e comida caseira.', 7);
SET @com_ep_02 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=800', 'Massas de Todo Dia', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'Receitas de massas, molhos, nhoques e preparos italianos.', 3);
SET @com_ep_03 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1547592166-23ac45744acd?w=800', 'Doce Cantinho', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'Bolos, biscoitos, sobremesas e confeitaria para compartilhar.', 2);
SET @com_ep_04 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800', 'Verde no Prato', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'Receitas vegetarianas, legumes e preparos à base de plantas.', 10);
SET @com_ep_05 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800', 'Cozinha em 30 Minutos', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'Sugestões práticas para almoço e jantar nos dias corridos.', 16);
SET @com_ep_06 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800', 'Pães Feitos em Casa', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'Pães, focaccias, fermentação e receitas de forno.', 12);
SET @com_ep_07 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=800', 'Peixes e Sabores do Mar', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'Peixes, frutos do mar e acompanhamentos leves.', 5);
SET @com_ep_08 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1547592166-23ac45744acd?w=800', 'Sopas para Aquecer', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'Caldos, cremes e sopas para todas as estações.', 13);
SET @com_ep_09 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800', 'Saladas Completas', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'Saladas variadas, molhos caseiros e refeições frescas.', 9);
SET @com_ep_10 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800', 'Churrasco de Fim de Semana', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'Cortes, acompanhamentos e preparos na grelha.', 6);
SET @com_ep_11 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800', 'Lanches Artesanais', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'Sanduíches, tortas, petiscos e opções para dividir.', 11);
SET @com_ep_12 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=800', 'Culinária do Mundo', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'Receitas de diferentes países e combinações de temperos.', 8);
SET @com_ep_13 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1547592166-23ac45744acd?w=800', 'Receitas Econômicas', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'Pratos acessíveis com ingredientes simples e bom rendimento.', 15);
SET @com_ep_14 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800', 'Cozinha para a Família', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'Receitas para reuniões, almoços e ocasiões especiais.', 1);
SET @com_ep_15 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800', 'Doces com Frutas', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'Sobremesas que valorizam frutas frescas e da estação.', 2);
SET @com_ep_16 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800', 'Cozinha sem Carne', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'Pratos vegetarianos nutritivos e cheios de sabor.', 10);
SET @com_ep_17 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=800', 'Arroz e Grãos', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'Risotos, arroz de forno, quinoa, feijões e cereais.', 1);
SET @com_ep_18 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1547592166-23ac45744acd?w=800', 'Temperos e Ervas', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'Dicas e receitas com ervas, especiarias e molhos.', 8);
SET @com_ep_19 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800', 'Receitas de Uma Panela', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'Preparos práticos que facilitam a rotina e a limpeza.', 16);
SET @com_ep_20 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800', 'Petiscos para Compartilhar', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'Entradas, pastas e pequenas porções para encontros.', 11);
SET @com_ep_21 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800', 'Cozinha Leve', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'Saladas, sopas e refeições com ingredientes variados.', 9);
SET @com_ep_22 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=800', 'Bolos de Casa', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'Bolos simples, coberturas e sobremesas de forno.', 2);
SET @com_ep_23 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1547592166-23ac45744acd?w=800', 'Carnes e Assados', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'Assados, carnes de panela e preparos para o fim de semana.', 4);
SET @com_ep_24 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800', 'Culinária Mediterrânea', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'Azeite, legumes, ervas, peixes e pratos inspirados no Mediterrâneo.', 8);
SET @com_ep_25 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=800', 'Cozinha Oriental', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'Yakisoba, pratos salteados e receitas inspiradas na Ásia.', 8);
SET @com_ep_26 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800', 'Café e Confeitaria', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1600', 'Bolos, bebidas quentes e acompanhamentos para o café.', 2);
SET @com_ep_27 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=800', 'Tortas Doces e Salgadas', 'https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1600', 'Receitas de tortas, quiches e massas recheadas.', 1);
SET @com_ep_28 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1547592166-23ac45744acd?w=800', 'Cozinha de Aproveitamento', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'Ideias para aproveitar ingredientes e reduzir desperdícios.', 15);
SET @com_ep_29 = LAST_INSERT_ID();
INSERT INTO tbl_comunidade (foto_url, nome, banner_url, descricao, id_categoria_principal) VALUES ('https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=800', 'Divulgacao Irregular - Teste de Moderacao', 'https://images.unsplash.com/photo-1498837167922-ddd27525d352?w=1600', 'CONTEUDO DE TESTE: comunidade criada para publicar spam, propaganda repetitiva e anuncios enganosos, em desacordo com as regras da plataforma.', 16);
SET @com_teste_denuncia = LAST_INSERT_ID();

INSERT INTO tbl_comunidade_usuario (id_comunidade, id_usuario, eh_criador) VALUES
(@com_ep_01, @usr_ep_01, TRUE),
(@com_ep_02, @usr_ep_02, TRUE),
(@com_ep_03, @usr_ep_03, TRUE),
(@com_ep_04, @usr_ep_04, TRUE),
(@com_ep_05, @usr_ep_05, TRUE),
(@com_ep_06, @usr_ep_06, TRUE),
(@com_ep_07, @usr_ep_07, TRUE),
(@com_ep_08, @usr_ep_08, TRUE),
(@com_ep_09, @usr_ep_09, TRUE),
(@com_ep_10, @usr_ep_10, TRUE),
(@com_ep_11, @usr_ep_11, TRUE),
(@com_ep_12, @usr_ep_12, TRUE),
(@com_ep_13, @usr_ep_13, TRUE),
(@com_ep_14, @usr_ep_14, TRUE),
(@com_ep_15, @usr_ep_15, TRUE),
(@com_ep_16, @usr_ep_16, TRUE),
(@com_ep_17, @usr_ep_17, TRUE),
(@com_ep_18, @usr_ep_18, TRUE),
(@com_ep_19, @usr_ep_19, TRUE),
(@com_ep_20, @usr_ep_20, TRUE),
(@com_ep_21, @usr_ep_21, TRUE),
(@com_ep_22, @usr_ep_22, TRUE),
(@com_ep_23, @usr_ep_23, TRUE),
(@com_ep_24, @usr_ep_24, TRUE),
(@com_ep_25, @usr_ep_25, TRUE),
(@com_ep_26, @usr_ep_26, TRUE),
(@com_ep_27, @usr_ep_27, TRUE),
(@com_ep_28, @usr_ep_28, TRUE),
(@com_ep_29, @usr_ep_29, TRUE),
(@com_teste_denuncia, @usr_teste_denuncia, TRUE);

INSERT INTO tbl_comunidade_usuario (id_comunidade, id_usuario, eh_criador) VALUES
(@com_ep_01, @usr_ep_30, FALSE),
(@com_ep_02, @usr_ep_31, FALSE),
(@com_ep_03, @usr_ep_32, FALSE),
(@com_ep_04, @usr_ep_33, FALSE),
(@com_ep_05, @usr_ep_34, FALSE),
(@com_ep_06, @usr_ep_35, FALSE),
(@com_ep_07, @usr_ep_36, FALSE),
(@com_ep_08, @usr_ep_37, FALSE),
(@com_ep_09, @usr_ep_38, FALSE),
(@com_ep_10, @usr_ep_39, FALSE),
(@com_ep_11, @usr_ep_40, FALSE),
(@com_ep_12, @usr_ep_41, FALSE),
(@com_ep_13, @usr_ep_42, FALSE),
(@com_ep_14, @usr_ep_43, FALSE),
(@com_ep_15, @usr_ep_44, FALSE),
(@com_ep_16, @usr_ep_45, FALSE),
(@com_ep_17, @usr_ep_46, FALSE),
(@com_ep_18, @usr_ep_47, FALSE),
(@com_ep_19, @usr_ep_48, FALSE),
(@com_ep_20, @usr_ep_49, FALSE),
(@com_ep_21, @usr_ep_30, FALSE),
(@com_ep_22, @usr_ep_31, FALSE),
(@com_ep_23, @usr_ep_32, FALSE),
(@com_ep_24, @usr_ep_33, FALSE),
(@com_ep_25, @usr_ep_34, FALSE),
(@com_ep_26, @usr_ep_35, FALSE),
(@com_ep_27, @usr_ep_36, FALSE),
(@com_ep_28, @usr_ep_37, FALSE),
(@com_ep_29, @usr_ep_38, FALSE),
(@com_teste_denuncia, @usr_ep_01, FALSE),
(@com_teste_denuncia, @usr_ep_02, FALSE),
(@com_teste_denuncia, @usr_ep_03, FALSE),
(@com_teste_denuncia, @usr_ep_04, FALSE),
(@com_teste_denuncia, @usr_ep_05, FALSE),
(@com_teste_denuncia, @usr_ep_06, FALSE),
(@com_teste_denuncia, @usr_ep_07, FALSE),
(@com_teste_denuncia, @usr_ep_08, FALSE),
(@com_teste_denuncia, @usr_ep_09, FALSE),
(@com_teste_denuncia, @usr_ep_10, FALSE);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Panqueca de banana e aveia', 'Panqueca de banana e aveia com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:20:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 1, 1, 2, @usr_ep_01);
SET @rec_ep_001 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Banana-nanica', '2', @rec_ep_001, 5),
('Ovo', '2', @rec_ep_001, 5),
('Aveia', '80', @rec_ep_001, 1),
('Leite', '60', @rec_ep_001, 3),
('Canela em pó', '2', @rec_ep_001, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Amasse a banana-nanica e misture com ovo, aveia e leite até formar uma massa uniforme.', 1, @rec_ep_001),
('Aqueça uma frigideira antiaderente e cozinhe pequenas porções dos dois lados, em fogo médio.', 2, @rec_ep_001),
('Sirva as panquecas ainda mornas, finalizando com canela a gosto.', 3, @rec_ep_001);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_ep_001);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_001, 2), (@rec_ep_001, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_01, @rec_ep_001);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Tapioca com queijo minas', 'Tapioca com queijo minas com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:12:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 1, 1, 1, @usr_ep_02);
SET @rec_ep_002 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Tapioca', '100', @rec_ep_002, 1),
('Queijo minas', '60', @rec_ep_002, 1),
('Tomate', '1', @rec_ep_002, 5),
('Orégano', '2', @rec_ep_002, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique e deixe separados tapioca, queijo minas e os demais ingredientes.', 1, @rec_ep_002),
('Aqueça uma frigideira, prepare tapioca e incorpore queijo minas até aquecer e dourar levemente.', 2, @rec_ep_002),
('Ajuste os temperos, finalize com orégano e sirva imediatamente.', 3, @rec_ep_002);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_ep_002);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_002, 2), (@rec_ep_002, 3);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_02, @rec_ep_002);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Omelete de espinafre', 'Omelete de espinafre com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:15:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 1, 1, 1, @usr_ep_03);
SET @rec_ep_003 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Ovo', '3', @rec_ep_003, 5),
('Espinafre', '50', @rec_ep_003, 1),
('Queijo minas', '30', @rec_ep_003, 1),
('Cebola', '20', @rec_ep_003, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata os ovos e misture com espinafre e queijo minas.', 1, @rec_ep_003),
('Despeje em frigideira untada e cozinhe em fogo baixo até firmar; dobre com cuidado.', 2, @rec_ep_003),
('Finalize com cebola e sirva ainda quente.', 3, @rec_ep_003);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_ep_003);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_003, 3), (@rec_ep_003, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_03, @rec_ep_003);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Overnight oats de morango', 'Overnight oats de morango com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:10:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 1, 1, 1, @usr_ep_04);
SET @rec_ep_004 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Aveia', '60', @rec_ep_004, 1),
('Iogurte natural', '120', @rec_ep_004, 1),
('Leite', '80', @rec_ep_004, 3),
('Morango', '80', @rec_ep_004, 1),
('Chia', '5', @rec_ep_004, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture aveia, iogurte natural e leite em um recipiente com tampa.', 1, @rec_ep_004),
('Acrescente as frutas e sementes, mexa e mantenha refrigerado até que a aveia fique macia.', 2, @rec_ep_004),
('Sirva gelado, misturando novamente antes de consumir.', 3, @rec_ep_004);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_ep_004);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_004, 2), (@rec_ep_004, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_04, @rec_ep_004);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Cuscuz com ovo mexido', 'Cuscuz com ovo mexido com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:20:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 1, 1, 2, @usr_ep_05);
SET @rec_ep_005 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de milho', '100', @rec_ep_005, 1),
('Água', '100', @rec_ep_005, 3),
('Ovo', '2', @rec_ep_005, 5),
('Manteiga', '10', @rec_ep_005, 1),
('Queijo minas', '25', @rec_ep_005, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Hidrate a farinha de milho com água e uma pitada de sal, deixando descansar por alguns minutos.', 1, @rec_ep_005),
('Cozinhe o cuscuz na cuscuzeira até ficar macio e prepare os ovos mexidos em uma frigideira à parte.', 2, @rec_ep_005),
('Solte o cuscuz com um garfo, incorpore a manteiga e sirva com os ovos e o queijo.', 3, @rec_ep_005);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_ep_005);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_005, 1), (@rec_ep_005, 3);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_05, @rec_ep_005);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Pão de queijo de frigideira', 'Pão de queijo de frigideira com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:12:00', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200', NULL, 1, 1, 1, @usr_ep_06);
SET @rec_ep_006 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Ovo', '1', @rec_ep_006, 5),
('Polvilho doce', '50', @rec_ep_006, 1),
('Queijo minas', '40', @rec_ep_006, 1),
('Iogurte natural', '30', @rec_ep_006, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique e deixe separados ovo, polvilho doce e os demais ingredientes.', 1, @rec_ep_006),
('Aqueça uma frigideira, prepare ovo e incorpore polvilho doce até aquecer e dourar levemente.', 2, @rec_ep_006),
('Ajuste os temperos, finalize com iogurte natural e sirva imediatamente.', 3, @rec_ep_006);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_ep_006);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_006, 2), (@rec_ep_006, 3);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_06, @rec_ep_006);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Mingau de cacau', 'Mingau de cacau com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:12:00', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1200', NULL, 1, 1, 1, @usr_ep_07);
SET @rec_ep_007 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Leite', '250', @rec_ep_007, 3),
('Aveia', '40', @rec_ep_007, 1),
('Cacau em pó', '10', @rec_ep_007, 1),
('Açúcar', '10', @rec_ep_007, 1),
('Canela em pó', '2', @rec_ep_007, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Dissolva aveia e cacau em pó em parte do leite ainda frio.', 1, @rec_ep_007),
('Leve ao fogo baixo com o restante do líquido, mexendo sempre até engrossar.', 2, @rec_ep_007),
('Sirva quente e finalize com açúcar e canela.', 3, @rec_ep_007);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_ep_007);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_007, 4), (@rec_ep_007, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_07, @rec_ep_007);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Vitamina de banana e amendoim', 'Vitamina de banana e amendoim com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:08:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 1, 1, 2, @usr_ep_08);
SET @rec_ep_008 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Banana', '1', @rec_ep_008, 5),
('Leite', '250', @rec_ep_008, 3),
('Amendoim', '15', @rec_ep_008, 1),
('Aveia', '20', @rec_ep_008, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Higienize e corte banana em pedaços menores.', 1, @rec_ep_008),
('Coloque banana, leite e amendoim no liquidificador e bata até ficar homogêneo.', 2, @rec_ep_008),
('Sirva em seguida; ajuste a textura com um pouco mais de líquido, se necessário.', 3, @rec_ep_008);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (8, @rec_ep_008);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_008, 11), (@rec_ep_008, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_08, @rec_ep_008);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Tostex caprese', 'Tostex caprese com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:10:00', 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=1200', NULL, 1, 1, 1, @usr_ep_09);
SET @rec_ep_009 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Pão de forma', '2', @rec_ep_009, 5),
('Muçarela', '50', @rec_ep_009, 1),
('Tomate', '40', @rec_ep_009, 1),
('Manjericão', '3', @rec_ep_009, 1),
('Azeite', '5', @rec_ep_009, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare pão de forma e corte muçarela e tomate em fatias.', 1, @rec_ep_009),
('Monte as camadas do recheio entre as fatias de pão e leve à sanduicheira ou frigideira.', 2, @rec_ep_009),
('Doure dos dois lados, corte ao meio e sirva ainda quente.', 3, @rec_ep_009);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_ep_009);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_009, 5), (@rec_ep_009, 10);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_09, @rec_ep_009);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Waffle de iogurte', 'Waffle de iogurte com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 2, 1, 4, @usr_ep_10);
SET @rec_ep_010 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '150', @rec_ep_010, 1),
('Ovo', '1', @rec_ep_010, 5),
('Iogurte natural', '100', @rec_ep_010, 1),
('Leite', '60', @rec_ep_010, 3),
('Fermento químico', '5', @rec_ep_010, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture farinha de trigo, ovo e iogurte natural até obter uma massa lisa.', 1, @rec_ep_010),
('Aqueça a máquina de waffle untada e distribua uma porção da massa sem preencher até a borda.', 2, @rec_ep_010),
('Asse até dourar e sirva com frutas ou acompanhamentos a gosto.', 3, @rec_ep_010);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_ep_010);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_010, 2), (@rec_ep_010, 4);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_10, @rec_ep_010);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Frango assado com batatas', 'Frango assado com batatas com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:10:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 2, 2, 4, @usr_ep_11);
SET @rec_ep_011 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Coxa de frango', '1', @rec_ep_011, 2),
('Batata', '500', @rec_ep_011, 1),
('Alho', '4', @rec_ep_011, 5),
('Azeite', '30', @rec_ep_011, 3),
('Alecrim', '3', @rec_ep_011, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere coxa de frango com sal, alho e os temperos da receita.', 1, @rec_ep_011),
('Disponha coxa de frango e batata em assadeira, regue com azeite e leve ao forno preaquecido a 200°C até cozinhar e dourar.', 2, @rec_ep_011),
('Vire os ingredientes na metade do tempo, confira o cozimento e sirva.', 3, @rec_ep_011);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_011);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_011, 1), (@rec_ep_011, 8);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_11, @rec_ep_011);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Carne de panela com cenoura', 'Carne de panela com cenoura com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:20:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 2, 2, 5, @usr_ep_12);
SET @rec_ep_012 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Acém', '700', @rec_ep_012, 1),
('Cenoura', '2', @rec_ep_012, 5),
('Batata', '300', @rec_ep_012, 1),
('Cebola', '1', @rec_ep_012, 5),
('Caldo de carne', '500', @rec_ep_012, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique acém, cenoura e os demais ingredientes; deixe tudo organizado antes de começar.', 1, @rec_ep_012),
('Aqueça uma panela, refogue os temperos e cozinhe acém com os demais ingredientes até ficarem macios.', 2, @rec_ep_012),
('Ajuste o sal, finalize com ervas frescas e sirva.', 3, @rec_ep_012);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_012);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_012, 1), (@rec_ep_012, 7);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_12, @rec_ep_012);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Strogonoff de frango', 'Strogonoff de frango com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 2, 1, 4, @usr_ep_13);
SET @rec_ep_013 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Peito de frango', '500', @rec_ep_013, 1),
('Creme de leite', '200', @rec_ep_013, 1),
('Champignon', '100', @rec_ep_013, 1),
('Molho de tomate', '100', @rec_ep_013, 1),
('Mostarda', '15', @rec_ep_013, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique e deixe separados peito de frango, creme de leite e os demais ingredientes.', 1, @rec_ep_013),
('Aqueça uma frigideira, prepare peito de frango e incorpore creme de leite até aquecer e dourar levemente.', 2, @rec_ep_013),
('Ajuste os temperos, finalize com molho de tomate e sirva imediatamente.', 3, @rec_ep_013);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_013);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_013, 1), (@rec_ep_013, 8);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_13, @rec_ep_013);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Moqueca de peixe', 'Moqueca de peixe com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:50:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 3, 2, 4, @usr_ep_14);
SET @rec_ep_014 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Tilápia', '600', @rec_ep_014, 1),
('Tomate', '2', @rec_ep_014, 5),
('Pimentão vermelho', '1', @rec_ep_014, 5),
('Leite de coco', '200', @rec_ep_014, 3),
('Coentro', '10', @rec_ep_014, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique tilápia, tomate e os demais ingredientes; deixe tudo organizado antes de começar.', 1, @rec_ep_014),
('Aqueça uma panela, refogue os temperos e cozinhe tilápia com os demais ingredientes até ficarem macios.', 2, @rec_ep_014),
('Ajuste o sal, finalize com ervas frescas e sirva.', 3, @rec_ep_014);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_014);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_014, 9), (@rec_ep_014, 23);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_14, @rec_ep_014);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Escondidinho de frango', 'Escondidinho de frango com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:55:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 2, 2, 6, @usr_ep_15);
SET @rec_ep_015 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Peito de frango', '400', @rec_ep_015, 1),
('Mandioca', '700', @rec_ep_015, 1),
('Requeijão', '150', @rec_ep_015, 1),
('Cebola', '1', @rec_ep_015, 5),
('Parmesão', '40', @rec_ep_015, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare peito de frango e mandioca, cortando ou cozinhando previamente quando necessário.', 1, @rec_ep_015),
('Monte as camadas em um refratário, distribua os ingredientes e finalize com queijo ou cobertura.', 2, @rec_ep_015),
('Leve ao forno preaquecido a 180°C até aquecer por completo e dourar a superfície.', 3, @rec_ep_015);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_015);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_015, 1), (@rec_ep_015, 8);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_15, @rec_ep_015);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Feijão tropeiro', 'Feijão tropeiro com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:40:00', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200', NULL, 2, 2, 5, @usr_ep_16);
SET @rec_ep_016 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Feijão carioca', '400', @rec_ep_016, 1),
('Bacon', '100', @rec_ep_016, 1),
('Ovo', '3', @rec_ep_016, 5),
('Farinha de mandioca', '120', @rec_ep_016, 1),
('Couve-manteiga', '100', @rec_ep_016, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique e deixe separados feijão carioca, bacon e os demais ingredientes.', 1, @rec_ep_016),
('Aqueça uma frigideira, prepare feijão carioca e incorpore bacon até aquecer e dourar levemente.', 2, @rec_ep_016),
('Ajuste os temperos, finalize com farinha de mandioca e sirva imediatamente.', 3, @rec_ep_016);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_016);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_016, 1), (@rec_ep_016, 7);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_16, @rec_ep_016);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Arroz carreteiro', 'Arroz carreteiro com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1200', NULL, 2, 1, 4, @usr_ep_17);
SET @rec_ep_017 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Arroz', '300', @rec_ep_017, 1),
('Carne seca', '250', @rec_ep_017, 1),
('Cebola', '1', @rec_ep_017, 5),
('Tomate', '2', @rec_ep_017, 5),
('Salsinha', '10', @rec_ep_017, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique arroz, carne seca e os demais ingredientes; deixe tudo organizado antes de começar.', 1, @rec_ep_017),
('Aqueça uma panela, refogue os temperos e cozinhe arroz com os demais ingredientes até ficarem macios.', 2, @rec_ep_017),
('Ajuste o sal, finalize com ervas frescas e sirva.', 3, @rec_ep_017);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_017);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_017, 1), (@rec_ep_017, 7);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_17, @rec_ep_017);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Bife acebolado', 'Bife acebolado com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 3, 1, 2, @usr_ep_18);
SET @rec_ep_018 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Alcatra', '400', @rec_ep_018, 1),
('Cebola', '2', @rec_ep_018, 5),
('Alho', '2', @rec_ep_018, 5),
('Azeite', '15', @rec_ep_018, 3),
('Pimenta-do-reino', '2', @rec_ep_018, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere alcatra com limão, alho, sal e pimenta a gosto.', 1, @rec_ep_018),
('Aqueça uma grelha ou frigideira e doure a proteína dos dois lados, respeitando a espessura do corte.', 2, @rec_ep_018),
('Retire do fogo, deixe descansar brevemente e sirva com os acompanhamentos.', 3, @rec_ep_018);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_018);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_018, 1), (@rec_ep_018, 7);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_18, @rec_ep_018);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Abobrinha recheada com carne', 'Abobrinha recheada com carne com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=1200', NULL, 2, 2, 4, @usr_ep_19);
SET @rec_ep_019 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Abobrinha', '2', @rec_ep_019, 5),
('Carne moída', '300', @rec_ep_019, 1),
('Tomate', '1', @rec_ep_019, 5),
('Muçarela', '80', @rec_ep_019, 1),
('Cebola', '1', @rec_ep_019, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere abobrinha com sal, alho e os temperos da receita.', 1, @rec_ep_019),
('Disponha abobrinha e carne moída em assadeira, regue com azeite e leve ao forno preaquecido a 200°C até cozinhar e dourar.', 2, @rec_ep_019),
('Vire os ingredientes na metade do tempo, confira o cozimento e sirva.', 3, @rec_ep_019);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_019);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_019, 7), (@rec_ep_019, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_19, @rec_ep_019);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Lasanha de berinjela', 'Lasanha de berinjela com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:00:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 2, 2, 6, @usr_ep_20);
SET @rec_ep_020 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Berinjela', '2', @rec_ep_020, 5),
('Molho de tomate', '300', @rec_ep_020, 1),
('Muçarela', '200', @rec_ep_020, 1),
('Parmesão', '40', @rec_ep_020, 1),
('Manjericão', '5', @rec_ep_020, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare berinjela e molho de tomate, cortando ou cozinhando previamente quando necessário.', 1, @rec_ep_020),
('Monte as camadas em um refratário, distribua os ingredientes e finalize com queijo ou cobertura.', 2, @rec_ep_020),
('Leve ao forno preaquecido a 180°C até aquecer por completo e dourar a superfície.', 3, @rec_ep_020);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_ep_020);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_020, 10), (@rec_ep_020, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_20, @rec_ep_020);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Espaguete alho e óleo', 'Espaguete alho e óleo com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:20:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 1, 1, 2, @usr_ep_21);
SET @rec_ep_021 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Espaguete', '250', @rec_ep_021, 1),
('Alho', '4', @rec_ep_021, 5),
('Azeite', '40', @rec_ep_021, 3),
('Salsinha', '10', @rec_ep_021, 1),
('Pimenta calabresa', '2', @rec_ep_021, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe espaguete em água fervente até ficar al dente e reserve um pouco da água do cozimento.', 1, @rec_ep_021),
('Prepare o molho com alho, azeite e os temperos em uma frigideira.', 2, @rec_ep_021),
('Misture a massa ao molho, ajuste a consistência com a água reservada e sirva.', 3, @rec_ep_021);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_ep_021);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_021, 6), (@rec_ep_021, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_21, @rec_ep_021);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Penne ao pesto', 'Penne ao pesto com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 2, 1, 3, @usr_ep_22);
SET @rec_ep_022 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Penne', '250', @rec_ep_022, 1),
('Manjericão', '30', @rec_ep_022, 1),
('Parmesão', '40', @rec_ep_022, 1),
('Azeite', '60', @rec_ep_022, 3),
('Nozes', '20', @rec_ep_022, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe penne em água fervente até ficar al dente e reserve um pouco da água do cozimento.', 1, @rec_ep_022),
('Prepare o molho com manjericão, parmesão e os temperos em uma frigideira.', 2, @rec_ep_022),
('Misture a massa ao molho, ajuste a consistência com a água reservada e sirva.', 3, @rec_ep_022);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_ep_022);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_022, 6), (@rec_ep_022, 10);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_22, @rec_ep_022);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Nhoque de batata ao sugo', 'Nhoque de batata ao sugo com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:00:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 2, 2, 4, @usr_ep_23);
SET @rec_ep_023 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Batata', '600', @rec_ep_023, 1),
('Farinha de trigo', '180', @rec_ep_023, 1),
('Ovo', '1', @rec_ep_023, 5),
('Molho de tomate', '300', @rec_ep_023, 1),
('Parmesão', '30', @rec_ep_023, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe batata em água fervente até ficar al dente e reserve um pouco da água do cozimento.', 1, @rec_ep_023),
('Prepare o molho com farinha de trigo, ovo e os temperos em uma frigideira.', 2, @rec_ep_023),
('Misture a massa ao molho, ajuste a consistência com a água reservada e sirva.', 3, @rec_ep_023);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_ep_023);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_023, 6), (@rec_ep_023, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_23, @rec_ep_023);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Risoto de limão-siciliano', 'Risoto de limão-siciliano com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:40:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 3, 2, 4, @usr_ep_24);
SET @rec_ep_024 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Arroz arbóreo', '300', @rec_ep_024, 1),
('Limão-siciliano', '1', @rec_ep_024, 5),
('Caldo de legumes', '900', @rec_ep_024, 3),
('Manteiga', '40', @rec_ep_024, 1),
('Parmesão', '70', @rec_ep_024, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Aqueça o caldo e mantenha-o quente em uma panela separada.', 1, @rec_ep_024),
('Refogue arroz arbóreo e incorpore o arroz, adicionando o caldo aos poucos e mexendo até ficar cremoso.', 2, @rec_ep_024),
('Finalize com manteiga, ajuste os temperos e sirva imediatamente.', 3, @rec_ep_024);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_ep_024);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_024, 10), (@rec_ep_024, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_24, @rec_ep_024);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Yakisoba de legumes', 'Yakisoba de legumes com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:30:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 2, 1, 3, @usr_ep_25);
SET @rec_ep_025 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Macarrão', '250', @rec_ep_025, 1),
('Brócolis', '100', @rec_ep_025, 1),
('Cenoura', '1', @rec_ep_025, 5),
('Repolho', '100', @rec_ep_025, 1),
('Molho de soja', '40', @rec_ep_025, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte macarrão, brócolis e cenoura em pedaços de tamanho semelhante.', 1, @rec_ep_025),
('Aqueça uma frigideira grande ou wok, salteie os ingredientes em etapas e acrescente o molho.', 2, @rec_ep_025),
('Misture até que tudo esteja cozido, mantendo os vegetais firmes, e sirva.', 3, @rec_ep_025);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_ep_025);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_025, 10), (@rec_ep_025, 26);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_25, @rec_ep_025);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Arroz de forno com legumes', 'Arroz de forno com legumes com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:40:00', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200', NULL, 1, 1, 5, @usr_ep_26);
SET @rec_ep_026 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Arroz', '300', @rec_ep_026, 1),
('Milho verde', '100', @rec_ep_026, 1),
('Cenoura', '1', @rec_ep_026, 5),
('Ervilha', '80', @rec_ep_026, 1),
('Muçarela', '100', @rec_ep_026, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare arroz e milho verde, cortando ou cozinhando previamente quando necessário.', 1, @rec_ep_026),
('Monte as camadas em um refratário, distribua os ingredientes e finalize com queijo ou cobertura.', 2, @rec_ep_026),
('Leve ao forno preaquecido a 180°C até aquecer por completo e dourar a superfície.', 3, @rec_ep_026);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_026);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_026, 1), (@rec_ep_026, 10);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_26, @rec_ep_026);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Panqueca de frango ao molho', 'Panqueca de frango ao molho com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:50:00', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1200', NULL, 2, 2, 4, @usr_ep_27);
SET @rec_ep_027 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '200', @rec_ep_027, 1),
('Leite', '300', @rec_ep_027, 3),
('Ovo', '2', @rec_ep_027, 5),
('Peito de frango', '300', @rec_ep_027, 1),
('Molho de tomate', '200', @rec_ep_027, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata a farinha, o leite e os ovos até obter uma massa lisa e deixe descansar por alguns minutos.', 1, @rec_ep_027),
('Prepare o recheio de peito de frango, distribua porções da massa em frigideira e doure dos dois lados.', 2, @rec_ep_027),
('Recheie, enrole as panquecas, cubra com molho e aqueça antes de servir.', 3, @rec_ep_027);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_027);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_027, 1), (@rec_ep_027, 8);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_27, @rec_ep_027);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Torta de liquidificador de legumes', 'Torta de liquidificador de legumes com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:50:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 1, 1, 8, @usr_ep_28);
SET @rec_ep_028 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '250', @rec_ep_028, 1),
('Leite', '250', @rec_ep_028, 3),
('Ovo', '3', @rec_ep_028, 5),
('Abobrinha', '1', @rec_ep_028, 5),
('Cenoura', '1', @rec_ep_028, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare o recheio com farinha de trigo, leite e os temperos, deixando esfriar levemente.', 1, @rec_ep_028),
('Bata os ingredientes líquidos da massa, incorpore a farinha e coloque metade em uma forma untada.', 2, @rec_ep_028),
('Distribua o recheio, cubra com o restante da massa e asse a 180°C até dourar.', 3, @rec_ep_028);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_028);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_028, 3), (@rec_ep_028, 10);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_28, @rec_ep_028);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Quiche de alho-poró', 'Quiche de alho-poró com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:00:00', 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=1200', NULL, 2, 2, 6, @usr_ep_29);
SET @rec_ep_029 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '200', @rec_ep_029, 1),
('Manteiga', '100', @rec_ep_029, 1),
('Alho-poró', '1', @rec_ep_029, 5),
('Creme de leite', '200', @rec_ep_029, 1),
('Ovo', '3', @rec_ep_029, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture a farinha e a manteiga até formar uma massa, forre uma forma e leve para pré-assar.', 1, @rec_ep_029),
('Refogue alho-poró e misture com creme de leite e os ovos.', 2, @rec_ep_029),
('Distribua o recheio sobre a massa e asse a 180°C até o centro firmar.', 3, @rec_ep_029);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_029);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_029, 10), (@rec_ep_029, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_29, @rec_ep_029);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Pizza de frigideira marguerita', 'Pizza de frigideira marguerita com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 1, 1, 2, @usr_ep_30);
SET @rec_ep_030 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '180', @rec_ep_030, 1),
('Molho de tomate', '80', @rec_ep_030, 1),
('Muçarela', '100', @rec_ep_030, 1),
('Tomate', '1', @rec_ep_030, 5),
('Manjericão', '5', @rec_ep_030, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture a farinha com água e um pouco de sal até formar uma massa macia; abra em disco.', 1, @rec_ep_030),
('Espalhe molho de tomate, adicione muçarela e distribua os demais ingredientes sobre a massa.', 2, @rec_ep_030),
('Tampe a frigideira e cozinhe em fogo baixo até a base dourar e o queijo derreter.', 3, @rec_ep_030);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_030);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_030, 6), (@rec_ep_030, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_01, @rec_ep_030);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Frango xadrez', 'Frango xadrez com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 2, 1, 3, @usr_ep_31);
SET @rec_ep_031 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Peito de frango', '400', @rec_ep_031, 1),
('Pimentão vermelho', '1', @rec_ep_031, 5),
('Pimentão verde', '1', @rec_ep_031, 5),
('Cebola', '1', @rec_ep_031, 5),
('Molho de soja', '30', @rec_ep_031, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte peito de frango, pimentão vermelho e pimentão verde em pedaços de tamanho semelhante.', 1, @rec_ep_031),
('Aqueça uma frigideira grande ou wok, salteie os ingredientes em etapas e acrescente o molho.', 2, @rec_ep_031),
('Misture até que tudo esteja cozido, mantendo os vegetais firmes, e sirva.', 3, @rec_ep_031);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_031);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_031, 8), (@rec_ep_031, 25);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_02, @rec_ep_031);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Almôndegas ao sugo', 'Almôndegas ao sugo com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 2, 2, 4, @usr_ep_32);
SET @rec_ep_032 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Carne moída', '500', @rec_ep_032, 1),
('Ovo', '1', @rec_ep_032, 5),
('Farinha de rosca', '40', @rec_ep_032, 1),
('Molho de tomate', '300', @rec_ep_032, 1),
('Alho', '2', @rec_ep_032, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture a carne moída com ovo, farinha de rosca e temperos; modele bolinhas de tamanho semelhante.', 1, @rec_ep_032),
('Doure as almôndegas em uma panela com um fio de azeite, virando para selar os lados.', 2, @rec_ep_032),
('Acrescente o molho de tomate e cozinhe em fogo baixo até as almôndegas ficarem bem cozidas.', 3, @rec_ep_032);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_032);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_032, 7), (@rec_ep_032, 23);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_03, @rec_ep_032);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Carne assada com mostarda', 'Carne assada com mostarda com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:15:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 3, 2, 5, @usr_ep_33);
SET @rec_ep_033 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Maminha', '900', @rec_ep_033, 1),
('Mostarda dijon', '30', @rec_ep_033, 1),
('Alho', '3', @rec_ep_033, 5),
('Azeite', '20', @rec_ep_033, 3),
('Alecrim', '3', @rec_ep_033, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere maminha com sal, alho e os temperos da receita.', 1, @rec_ep_033),
('Disponha maminha e mostarda dijon em assadeira, regue com azeite e leve ao forno preaquecido a 200°C até cozinhar e dourar.', 2, @rec_ep_033),
('Vire os ingredientes na metade do tempo, confira o cozimento e sirva.', 3, @rec_ep_033);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_033);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_033, 7), (@rec_ep_033, 20);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_04, @rec_ep_033);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Lombo suíno com laranja', 'Lombo suíno com laranja com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:00:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 3, 2, 5, @usr_ep_34);
SET @rec_ep_034 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Lombo suíno', '800', @rec_ep_034, 1),
('Laranja', '2', @rec_ep_034, 5),
('Alho', '3', @rec_ep_034, 5),
('Mel', '20', @rec_ep_034, 1),
('Tomilho', '3', @rec_ep_034, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere lombo suíno com sal, alho e os temperos da receita.', 1, @rec_ep_034),
('Disponha lombo suíno e laranja em assadeira, regue com azeite e leve ao forno preaquecido a 200°C até cozinhar e dourar.', 2, @rec_ep_034),
('Vire os ingredientes na metade do tempo, confira o cozimento e sirva.', 3, @rec_ep_034);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_034);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_034, 1), (@rec_ep_034, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_05, @rec_ep_034);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Costelinha ao molho barbecue', 'Costelinha ao molho barbecue com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:30:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 3, 2, 4, @usr_ep_35);
SET @rec_ep_035 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Costelinha suína', '1', @rec_ep_035, 2),
('Molho barbecue', '120', @rec_ep_035, 1),
('Alho', '3', @rec_ep_035, 5),
('Páprica defumada', '5', @rec_ep_035, 1),
('Limão', '1', @rec_ep_035, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere costelinha suína com sal, alho e os temperos da receita.', 1, @rec_ep_035),
('Disponha costelinha suína e molho barbecue em assadeira, regue com azeite e leve ao forno preaquecido a 200°C até cozinhar e dourar.', 2, @rec_ep_035),
('Vire os ingredientes na metade do tempo, confira o cozimento e sirva.', 3, @rec_ep_035);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_035);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_035, 7), (@rec_ep_035, 20);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_06, @rec_ep_035);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Frango ao curry', 'Frango ao curry com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:40:00', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200', NULL, 2, 1, 4, @usr_ep_36);
SET @rec_ep_036 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Peito de frango', '500', @rec_ep_036, 1),
('Leite de coco', '200', @rec_ep_036, 3),
('Curry', '8', @rec_ep_036, 1),
('Cebola', '1', @rec_ep_036, 5),
('Gengibre', '10', @rec_ep_036, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique peito de frango, leite de coco e os demais ingredientes; deixe tudo organizado antes de começar.', 1, @rec_ep_036),
('Aqueça uma panela, refogue os temperos e cozinhe peito de frango com os demais ingredientes até ficarem macios.', 2, @rec_ep_036),
('Ajuste o sal, finalize com ervas frescas e sirva.', 3, @rec_ep_036);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_036);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_036, 8), (@rec_ep_036, 26);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_07, @rec_ep_036);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Picadinho bovino com legumes', 'Picadinho bovino com legumes com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:50:00', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1200', NULL, 2, 1, 4, @usr_ep_37);
SET @rec_ep_037 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Patinho', '500', @rec_ep_037, 1),
('Cenoura', '1', @rec_ep_037, 5),
('Batata', '2', @rec_ep_037, 5),
('Vagem', '100', @rec_ep_037, 1),
('Caldo de carne', '400', @rec_ep_037, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique patinho, cenoura e os demais ingredientes; deixe tudo organizado antes de começar.', 1, @rec_ep_037),
('Aqueça uma panela, refogue os temperos e cozinhe patinho com os demais ingredientes até ficarem macios.', 2, @rec_ep_037),
('Ajuste o sal, finalize com ervas frescas e sirva.', 3, @rec_ep_037);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_037);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_037, 1), (@rec_ep_037, 7);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_08, @rec_ep_037);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Kafta assada com ervas', 'Kafta assada com ervas com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 2, 1, 4, @usr_ep_38);
SET @rec_ep_038 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Carne moída', '500', @rec_ep_038, 1),
('Cebola', '1', @rec_ep_038, 5),
('Hortelã', '10', @rec_ep_038, 1),
('Salsinha', '10', @rec_ep_038, 1),
('Cominho', '4', @rec_ep_038, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere carne moída com sal, alho e os temperos da receita.', 1, @rec_ep_038),
('Disponha carne moída e cebola em assadeira, regue com azeite e leve ao forno preaquecido a 200°C até cozinhar e dourar.', 2, @rec_ep_038),
('Vire os ingredientes na metade do tempo, confira o cozimento e sirva.', 3, @rec_ep_038);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_038);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_038, 7), (@rec_ep_038, 25);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_09, @rec_ep_038);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Filé de frango ao limão', 'Filé de frango ao limão com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=1200', NULL, 2, 1, 2, @usr_ep_39);
SET @rec_ep_039 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Peito de frango', '350', @rec_ep_039, 1),
('Limão', '1', @rec_ep_039, 5),
('Alho', '2', @rec_ep_039, 5),
('Azeite', '15', @rec_ep_039, 3),
('Pimenta-do-reino', '2', @rec_ep_039, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere peito de frango com limão, alho, sal e pimenta a gosto.', 1, @rec_ep_039),
('Aqueça uma grelha ou frigideira e doure a proteína dos dois lados, respeitando a espessura do corte.', 2, @rec_ep_039),
('Retire do fogo, deixe descansar brevemente e sirva com os acompanhamentos.', 3, @rec_ep_039);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_039);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_039, 8), (@rec_ep_039, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_10, @rec_ep_039);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Rocambole de carne recheado', 'Rocambole de carne recheado com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:00:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 2, 2, 6, @usr_ep_40);
SET @rec_ep_040 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Carne moída', '700', @rec_ep_040, 1),
('Ovo', '2', @rec_ep_040, 5),
('Farinha de rosca', '50', @rec_ep_040, 1),
('Muçarela', '100', @rec_ep_040, 1),
('Cenoura', '1', @rec_ep_040, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare carne moída e ovo, cortando ou cozinhando previamente quando necessário.', 1, @rec_ep_040),
('Monte as camadas em um refratário, distribua os ingredientes e finalize com queijo ou cobertura.', 2, @rec_ep_040),
('Leve ao forno preaquecido a 180°C até aquecer por completo e dourar a superfície.', 3, @rec_ep_040);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_040);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_040, 7), (@rec_ep_040, 17);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_11, @rec_ep_040);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Tilápia com crosta de ervas', 'Tilápia com crosta de ervas com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:30:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 3, 1, 2, @usr_ep_41);
SET @rec_ep_041 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Tilápia', '400', @rec_ep_041, 1),
('Farinha de rosca', '50', @rec_ep_041, 1),
('Salsinha', '10', @rec_ep_041, 1),
('Limão', '1', @rec_ep_041, 5),
('Azeite', '15', @rec_ep_041, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere tilápia com sal, alho e os temperos da receita.', 1, @rec_ep_041),
('Disponha tilápia e farinha de rosca em assadeira, regue com azeite e leve ao forno preaquecido a 200°C até cozinhar e dourar.', 2, @rec_ep_041),
('Vire os ingredientes na metade do tempo, confira o cozimento e sirva.', 3, @rec_ep_041);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_041);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_041, 9), (@rec_ep_041, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_12, @rec_ep_041);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Salmão ao molho de maracujá', 'Salmão ao molho de maracujá com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 3, 2, 2, @usr_ep_42);
SET @rec_ep_042 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Salmão', '400', @rec_ep_042, 1),
('Maracujá', '2', @rec_ep_042, 5),
('Mel', '20', @rec_ep_042, 1),
('Manteiga', '20', @rec_ep_042, 1),
('Limão', '1', @rec_ep_042, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere salmão com limão, alho, sal e pimenta a gosto.', 1, @rec_ep_042),
('Aqueça uma grelha ou frigideira e doure a proteína dos dois lados, respeitando a espessura do corte.', 2, @rec_ep_042),
('Retire do fogo, deixe descansar brevemente e sirva com os acompanhamentos.', 3, @rec_ep_042);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_042);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_042, 9), (@rec_ep_042, 18);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_13, @rec_ep_042);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Sardinha assada com tomate', 'Sardinha assada com tomate com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 2, 1, 3, @usr_ep_43);
SET @rec_ep_043 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Sardinha', '500', @rec_ep_043, 1),
('Tomate', '2', @rec_ep_043, 5),
('Cebola roxa', '1', @rec_ep_043, 5),
('Azeite', '20', @rec_ep_043, 3),
('Salsinha', '10', @rec_ep_043, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere sardinha com sal, alho e os temperos da receita.', 1, @rec_ep_043),
('Disponha sardinha e tomate em assadeira, regue com azeite e leve ao forno preaquecido a 200°C até cozinhar e dourar.', 2, @rec_ep_043),
('Vire os ingredientes na metade do tempo, confira o cozimento e sirva.', 3, @rec_ep_043);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_043);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_043, 9), (@rec_ep_043, 23);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_14, @rec_ep_043);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Camarão ao alho e óleo', 'Camarão ao alho e óleo com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:20:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 3, 1, 2, @usr_ep_44);
SET @rec_ep_044 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Camarão', '400', @rec_ep_044, 1),
('Alho', '4', @rec_ep_044, 5),
('Azeite', '40', @rec_ep_044, 3),
('Limão', '1', @rec_ep_044, 5),
('Salsinha', '10', @rec_ep_044, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique e deixe separados camarão, alho e os demais ingredientes.', 1, @rec_ep_044),
('Aqueça uma frigideira, prepare camarão e incorpore alho até aquecer e dourar levemente.', 2, @rec_ep_044),
('Ajuste os temperos, finalize com limão e sirva imediatamente.', 3, @rec_ep_044);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_044);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_044, 9), (@rec_ep_044, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_15, @rec_ep_044);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Bolinho assado de bacalhau', 'Bolinho assado de bacalhau com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 3, 2, 5, @usr_ep_45);
SET @rec_ep_045 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Bacalhau', '300', @rec_ep_045, 1),
('Batata', '400', @rec_ep_045, 1),
('Ovo', '1', @rec_ep_045, 5),
('Salsinha', '10', @rec_ep_045, 1),
('Cebola', '1', @rec_ep_045, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare bacalhau e batata, cortando ou cozinhando previamente quando necessário.', 1, @rec_ep_045),
('Monte as camadas em um refratário, distribua os ingredientes e finalize com queijo ou cobertura.', 2, @rec_ep_045),
('Leve ao forno preaquecido a 180°C até aquecer por completo e dourar a superfície.', 3, @rec_ep_045);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_045);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_045, 9), (@rec_ep_045, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_16, @rec_ep_045);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Peixe em papillote com legumes', 'Peixe em papillote com legumes com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200', NULL, 3, 1, 2, @usr_ep_46);
SET @rec_ep_046 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Tilápia', '350', @rec_ep_046, 1),
('Abobrinha', '1', @rec_ep_046, 5),
('Cenoura', '1', @rec_ep_046, 5),
('Limão', '1', @rec_ep_046, 5),
('Azeite', '15', @rec_ep_046, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare porções individuais de tilápia e corte abobrinha e cenoura em fatias finas.', 1, @rec_ep_046),
('Disponha tudo sobre papel próprio para forno, tempere, regue com azeite e feche bem os pacotes.', 2, @rec_ep_046),
('Asse a 190°C até o peixe ficar cozido e os legumes macios; abra com cuidado ao servir.', 3, @rec_ep_046);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_046);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_046, 9), (@rec_ep_046, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_17, @rec_ep_046);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Torta cremosa de atum', 'Torta cremosa de atum com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:50:00', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1200', NULL, 2, 1, 8, @usr_ep_47);
SET @rec_ep_047 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Atum', '2', @rec_ep_047, 5),
('Farinha de trigo', '220', @rec_ep_047, 1),
('Leite', '250', @rec_ep_047, 3),
('Ovo', '3', @rec_ep_047, 5),
('Tomate', '1', @rec_ep_047, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare o recheio com atum, farinha de trigo e os temperos, deixando esfriar levemente.', 1, @rec_ep_047),
('Bata os ingredientes líquidos da massa, incorpore a farinha e coloque metade em uma forma untada.', 2, @rec_ep_047),
('Distribua o recheio, cubra com o restante da massa e asse a 180°C até dourar.', 3, @rec_ep_047);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_047);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_047, 9), (@rec_ep_047, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_18, @rec_ep_047);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Linguado grelhado com ervas', 'Linguado grelhado com ervas com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 3, 1, 2, @usr_ep_48);
SET @rec_ep_048 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Peixe', '400', @rec_ep_048, 1),
('Limão-siciliano', '1', @rec_ep_048, 5),
('Tomilho', '3', @rec_ep_048, 1),
('Azeite', '15', @rec_ep_048, 3),
('Alho', '1', @rec_ep_048, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere peixe com limão, alho, sal e pimenta a gosto.', 1, @rec_ep_048),
('Aqueça uma grelha ou frigideira e doure a proteína dos dois lados, respeitando a espessura do corte.', 2, @rec_ep_048),
('Retire do fogo, deixe descansar brevemente e sirva com os acompanhamentos.', 3, @rec_ep_048);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_048);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_048, 9), (@rec_ep_048, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_19, @rec_ep_048);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Arroz cremoso de camarão', 'Arroz cremoso de camarão com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:40:00', 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=1200', NULL, 3, 2, 4, @usr_ep_49);
SET @rec_ep_049 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Arroz', '250', @rec_ep_049, 1),
('Camarão', '300', @rec_ep_049, 1),
('Creme de leite', '100', @rec_ep_049, 1),
('Caldo de legumes', '500', @rec_ep_049, 3),
('Alho-poró', '1', @rec_ep_049, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Aqueça o caldo e mantenha-o quente em uma panela separada.', 1, @rec_ep_049),
('Refogue arroz e incorpore o arroz, adicionando o caldo aos poucos e mexendo até ficar cremoso.', 2, @rec_ep_049),
('Finalize com caldo de legumes, ajuste os temperos e sirva imediatamente.', 3, @rec_ep_049);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_049);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_049, 9), (@rec_ep_049, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_20, @rec_ep_049);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Bacalhau ao forno com batatas', 'Bacalhau ao forno com batatas com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:00:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 3, 2, 4, @usr_ep_01);
SET @rec_ep_050 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Bacalhau', '500', @rec_ep_050, 1),
('Batata', '500', @rec_ep_050, 1),
('Azeitona', '60', @rec_ep_050, 1),
('Cebola', '2', @rec_ep_050, 5),
('Azeite', '40', @rec_ep_050, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere bacalhau com sal, alho e os temperos da receita.', 1, @rec_ep_050),
('Disponha bacalhau e batata em assadeira, regue com azeite e leve ao forno preaquecido a 200°C até cozinhar e dourar.', 2, @rec_ep_050),
('Vire os ingredientes na metade do tempo, confira o cozimento e sirva.', 3, @rec_ep_050);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_050);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_050, 9), (@rec_ep_050, 23);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_21, @rec_ep_050);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Salada morna de grão-de-bico', 'Salada morna de grão-de-bico com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 1, 1, 3, @usr_ep_02);
SET @rec_ep_051 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Grão-de-bico', '300', @rec_ep_051, 1),
('Tomate-cereja', '120', @rec_ep_051, 1),
('Pepino', '1', @rec_ep_051, 5),
('Limão', '1', @rec_ep_051, 5),
('Azeite', '20', @rec_ep_051, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe grão-de-bico até ficar macio, mas sem desmanchar; escorra bem.', 1, @rec_ep_051),
('Misture tomate-cereja, pepino e os demais ingredientes em uma tigela grande.', 2, @rec_ep_051),
('Tempere com limão, azeite e ervas; sirva morna ou em temperatura ambiente.', 3, @rec_ep_051);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_051);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_051, 10), (@rec_ep_051, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_22, @rec_ep_051);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Tabule de quinoa', 'Tabule de quinoa com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 2, 1, 4, @usr_ep_03);
SET @rec_ep_052 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Quinoa', '180', @rec_ep_052, 1),
('Tomate', '2', @rec_ep_052, 5),
('Pepino', '1', @rec_ep_052, 5),
('Salsinha', '20', @rec_ep_052, 1),
('Limão', '1', @rec_ep_052, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Higienize e seque bem quinoa, tomate e os vegetais da receita.', 1, @rec_ep_052),
('Corte os ingredientes, coloque-os em uma tigela e misture delicadamente.', 2, @rec_ep_052),
('Prepare o tempero com azeite e limão, regue somente na hora de servir.', 3, @rec_ep_052);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_052);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_052, 10), (@rec_ep_052, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_23, @rec_ep_052);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Legumes assados com páprica', 'Legumes assados com páprica com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:40:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 1, 1, 4, @usr_ep_04);
SET @rec_ep_053 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Abóbora', '250', @rec_ep_053, 1),
('Abobrinha', '1', @rec_ep_053, 5),
('Cenoura', '2', @rec_ep_053, 5),
('Brócolis', '150', @rec_ep_053, 1),
('Páprica doce', '5', @rec_ep_053, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte abóbora, abobrinha e os demais vegetais em pedaços de tamanho semelhante.', 1, @rec_ep_053),
('Tempere com azeite, sal, ervas e especiarias; espalhe em uma assadeira sem amontoar.', 2, @rec_ep_053),
('Asse a 200°C, mexendo na metade do tempo, até dourar e ficar macio.', 3, @rec_ep_053);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_053);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_053, 10), (@rec_ep_053, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_24, @rec_ep_053);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Curry de grão-de-bico', 'Curry de grão-de-bico com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 2, 1, 4, @usr_ep_05);
SET @rec_ep_054 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Grão-de-bico', '300', @rec_ep_054, 1),
('Leite de coco', '200', @rec_ep_054, 3),
('Tomate', '2', @rec_ep_054, 5),
('Curry', '8', @rec_ep_054, 1),
('Espinafre', '80', @rec_ep_054, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique grão-de-bico, leite de coco e os demais ingredientes; deixe tudo organizado antes de começar.', 1, @rec_ep_054),
('Aqueça uma panela, refogue os temperos e cozinhe grão-de-bico com os demais ingredientes até ficarem macios.', 2, @rec_ep_054),
('Ajuste o sal, finalize com ervas frescas e sirva.', 3, @rec_ep_054);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_054);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_054, 10), (@rec_ep_054, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_25, @rec_ep_054);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Hambúrguer de lentilha', 'Hambúrguer de lentilha com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:40:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 1, 2, 4, @usr_ep_06);
SET @rec_ep_055 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Lentilha', '250', @rec_ep_055, 1),
('Aveia', '50', @rec_ep_055, 1),
('Cebola', '1', @rec_ep_055, 5),
('Alho', '2', @rec_ep_055, 5),
('Cominho', '3', @rec_ep_055, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe e amasse lentilha, depois misture com aveia e os temperos.', 1, @rec_ep_055),
('Modele os hambúrgueres e leve à geladeira por alguns minutos para firmar.', 2, @rec_ep_055),
('Doure em frigideira antiaderente com um fio de azeite e sirva no pão ou com salada.', 3, @rec_ep_055);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_055);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_055, 10), (@rec_ep_055, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_26, @rec_ep_055);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Torta de palmito', 'Torta de palmito com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:55:00', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200', NULL, 2, 2, 8, @usr_ep_07);
SET @rec_ep_056 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Palmito', '300', @rec_ep_056, 1),
('Farinha de trigo', '250', @rec_ep_056, 1),
('Manteiga', '100', @rec_ep_056, 1),
('Leite', '200', @rec_ep_056, 3),
('Cebola', '1', @rec_ep_056, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare o recheio com palmito, farinha de trigo e os temperos, deixando esfriar levemente.', 1, @rec_ep_056),
('Bata os ingredientes líquidos da massa, incorpore a farinha e coloque metade em uma forma untada.', 2, @rec_ep_056),
('Distribua o recheio, cubra com o restante da massa e asse a 180°C até dourar.', 3, @rec_ep_056);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_056);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_056, 10), (@rec_ep_056, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_27, @rec_ep_056);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Berinjela à parmegiana', 'Berinjela à parmegiana com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:50:00', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1200', NULL, 2, 2, 4, @usr_ep_08);
SET @rec_ep_057 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Berinjela', '2', @rec_ep_057, 5),
('Molho de tomate', '250', @rec_ep_057, 1),
('Muçarela', '150', @rec_ep_057, 1),
('Parmesão', '30', @rec_ep_057, 1),
('Manjericão', '5', @rec_ep_057, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare berinjela e molho de tomate, cortando ou cozinhando previamente quando necessário.', 1, @rec_ep_057),
('Monte as camadas em um refratário, distribua os ingredientes e finalize com queijo ou cobertura.', 2, @rec_ep_057),
('Leve ao forno preaquecido a 180°C até aquecer por completo e dourar a superfície.', 3, @rec_ep_057);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_057);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_057, 10), (@rec_ep_057, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_28, @rec_ep_057);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Ratatouille de forno', 'Ratatouille de forno com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:55:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 2, 2, 4, @usr_ep_09);
SET @rec_ep_058 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Abobrinha', '1', @rec_ep_058, 5),
('Berinjela', '1', @rec_ep_058, 5),
('Tomate', '3', @rec_ep_058, 5),
('Pimentão amarelo', '1', @rec_ep_058, 5),
('Azeite', '25', @rec_ep_058, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte abobrinha, berinjela e os demais vegetais em pedaços de tamanho semelhante.', 1, @rec_ep_058),
('Tempere com azeite, sal, ervas e especiarias; espalhe em uma assadeira sem amontoar.', 2, @rec_ep_058),
('Asse a 200°C, mexendo na metade do tempo, até dourar e ficar macio.', 3, @rec_ep_058);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_058);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_058, 10), (@rec_ep_058, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_29, @rec_ep_058);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Falafel assado', 'Falafel assado com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=1200', NULL, 1, 2, 4, @usr_ep_10);
SET @rec_ep_059 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Grão-de-bico', '300', @rec_ep_059, 1),
('Salsinha', '15', @rec_ep_059, 1),
('Alho', '2', @rec_ep_059, 5),
('Cominho', '4', @rec_ep_059, 1),
('Farinha de trigo', '30', @rec_ep_059, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte grão-de-bico, salsinha e os demais vegetais em pedaços de tamanho semelhante.', 1, @rec_ep_059),
('Tempere com azeite, sal, ervas e especiarias; espalhe em uma assadeira sem amontoar.', 2, @rec_ep_059),
('Asse a 200°C, mexendo na metade do tempo, até dourar e ficar macio.', 3, @rec_ep_059);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_059);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_059, 10), (@rec_ep_059, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_01, @rec_ep_059);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Escondidinho de cogumelos', 'Escondidinho de cogumelos com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:55:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 2, 2, 4, @usr_ep_11);
SET @rec_ep_060 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Cogumelo', '250', @rec_ep_060, 1),
('Mandioca', '600', @rec_ep_060, 1),
('Leite', '100', @rec_ep_060, 3),
('Manteiga', '30', @rec_ep_060, 1),
('Cebola', '1', @rec_ep_060, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare cogumelo e mandioca, cortando ou cozinhando previamente quando necessário.', 1, @rec_ep_060),
('Monte as camadas em um refratário, distribua os ingredientes e finalize com queijo ou cobertura.', 2, @rec_ep_060),
('Leve ao forno preaquecido a 180°C até aquecer por completo e dourar a superfície.', 3, @rec_ep_060);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_ep_060);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_060, 10), (@rec_ep_060, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_02, @rec_ep_060);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Salada tropical com frango', 'Salada tropical com frango com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 2, 1, 2, @usr_ep_12);
SET @rec_ep_061 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Peito de frango', '250', @rec_ep_061, 1),
('Alface', '1', @rec_ep_061, 5),
('Manga', '1', @rec_ep_061, 5),
('Cenoura', '1', @rec_ep_061, 5),
('Iogurte natural', '80', @rec_ep_061, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere o peito de frango e grelhe em frigideira até ficar completamente cozido; deixe amornar e fatie.', 1, @rec_ep_061),
('Higienize as folhas e misture com a manga e a cenoura em uma tigela grande.', 2, @rec_ep_061),
('Prepare o molho com iogurte e limão, distribua o frango sobre a salada e sirva.', 3, @rec_ep_061);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_061);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_061, 8), (@rec_ep_061, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_03, @rec_ep_061);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Caesar vegetariana', 'Caesar vegetariana com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:20:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 2, 1, 2, @usr_ep_13);
SET @rec_ep_062 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Alface', '1', @rec_ep_062, 5),
('Croutons', '60', @rec_ep_062, 1),
('Parmesão', '30', @rec_ep_062, 1),
('Iogurte natural', '100', @rec_ep_062, 1),
('Limão', '1', @rec_ep_062, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Higienize e seque bem alface, croutons e os vegetais da receita.', 1, @rec_ep_062),
('Corte os ingredientes, coloque-os em uma tigela e misture delicadamente.', 2, @rec_ep_062),
('Prepare o tempero com azeite e limão, regue somente na hora de servir.', 3, @rec_ep_062);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_062);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_062, 10), (@rec_ep_062, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_04, @rec_ep_062);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Salada de macarrão colorida', 'Salada de macarrão colorida com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 1, 1, 4, @usr_ep_14);
SET @rec_ep_063 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Macarrão', '250', @rec_ep_063, 1),
('Milho verde', '80', @rec_ep_063, 1),
('Ervilha', '80', @rec_ep_063, 1),
('Tomate-cereja', '100', @rec_ep_063, 1),
('Azeitona', '40', @rec_ep_063, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe macarrão até ficar al dente, escorra e deixe esfriar.', 1, @rec_ep_063),
('Misture a massa com os vegetais e demais ingredientes já preparados.', 2, @rec_ep_063),
('Tempere, leve à geladeira por alguns minutos e sirva fria.', 3, @rec_ep_063);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_063);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_063, 10), (@rec_ep_063, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_05, @rec_ep_063);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Salada de beterraba e laranja', 'Salada de beterraba e laranja com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:15:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 1, 1, 3, @usr_ep_15);
SET @rec_ep_064 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Beterraba', '2', @rec_ep_064, 5),
('Laranja', '2', @rec_ep_064, 5),
('Rúcula', '50', @rec_ep_064, 1),
('Azeite', '15', @rec_ep_064, 3),
('Limão', '1', @rec_ep_064, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Higienize e seque bem beterraba, laranja e os vegetais da receita.', 1, @rec_ep_064),
('Corte os ingredientes, coloque-os em uma tigela e misture delicadamente.', 2, @rec_ep_064),
('Prepare o tempero com azeite e limão, regue somente na hora de servir.', 3, @rec_ep_064);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_064);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_064, 10), (@rec_ep_064, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_06, @rec_ep_064);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Vinagrete de feijão-fradinho', 'Vinagrete de feijão-fradinho com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:20:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 1, 1, 4, @usr_ep_16);
SET @rec_ep_065 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Feijão fradinho', '250', @rec_ep_065, 1),
('Tomate', '2', @rec_ep_065, 5),
('Cebola roxa', '1', @rec_ep_065, 5),
('Pimentão verde', '1', @rec_ep_065, 5),
('Vinagre', '20', @rec_ep_065, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Higienize e seque bem feijão fradinho, tomate e os vegetais da receita.', 1, @rec_ep_065),
('Corte os ingredientes, coloque-os em uma tigela e misture delicadamente.', 2, @rec_ep_065),
('Prepare o tempero com azeite e limão, regue somente na hora de servir.', 3, @rec_ep_065);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_065);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_065, 10), (@rec_ep_065, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_07, @rec_ep_065);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Salada de folhas com manga', 'Salada de folhas com manga com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:15:00', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200', NULL, 2, 1, 2, @usr_ep_17);
SET @rec_ep_066 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Alface', '1', @rec_ep_066, 5),
('Rúcula', '50', @rec_ep_066, 1),
('Manga', '1', @rec_ep_066, 5),
('Nozes', '20', @rec_ep_066, 1),
('Azeite', '15', @rec_ep_066, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Higienize e seque bem alface, rúcula e os vegetais da receita.', 1, @rec_ep_066),
('Corte os ingredientes, coloque-os em uma tigela e misture delicadamente.', 2, @rec_ep_066),
('Prepare o tempero com azeite e limão, regue somente na hora de servir.', 3, @rec_ep_066);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_066);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_066, 10), (@rec_ep_066, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_08, @rec_ep_066);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Salada de batata e ervas', 'Salada de batata e ervas com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:30:00', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1200', NULL, 1, 1, 4, @usr_ep_18);
SET @rec_ep_067 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Batata', '500', @rec_ep_067, 1),
('Salsinha', '10', @rec_ep_067, 1),
('Cebolinha', '10', @rec_ep_067, 1),
('Mostarda', '15', @rec_ep_067, 1),
('Azeite', '20', @rec_ep_067, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe batata até ficar macio, mas sem desmanchar; escorra bem.', 1, @rec_ep_067),
('Misture salsinha, cebolinha e os demais ingredientes em uma tigela grande.', 2, @rec_ep_067),
('Tempere com limão, azeite e ervas; sirva morna ou em temperatura ambiente.', 3, @rec_ep_067);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_067);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_067, 10), (@rec_ep_067, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_09, @rec_ep_067);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Salada de quinoa e legumes', 'Salada de quinoa e legumes com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:30:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 2, 1, 3, @usr_ep_19);
SET @rec_ep_068 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Quinoa', '180', @rec_ep_068, 1),
('Abobrinha', '1', @rec_ep_068, 5),
('Cenoura', '1', @rec_ep_068, 5),
('Pepino', '1', @rec_ep_068, 5),
('Limão', '1', @rec_ep_068, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Higienize e seque bem quinoa, abobrinha e os vegetais da receita.', 1, @rec_ep_068),
('Corte os ingredientes, coloque-os em uma tigela e misture delicadamente.', 2, @rec_ep_068),
('Prepare o tempero com azeite e limão, regue somente na hora de servir.', 3, @rec_ep_068);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_068);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_068, 10), (@rec_ep_068, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_10, @rec_ep_068);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Salada de repolho crocante', 'Salada de repolho crocante com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:15:00', 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=1200', NULL, 1, 1, 4, @usr_ep_20);
SET @rec_ep_069 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Repolho', '200', @rec_ep_069, 1),
('Cenoura', '1', @rec_ep_069, 5),
('Maionese', '40', @rec_ep_069, 1),
('Iogurte natural', '60', @rec_ep_069, 1),
('Limão', '1', @rec_ep_069, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Higienize e seque bem repolho, cenoura e os vegetais da receita.', 1, @rec_ep_069),
('Corte os ingredientes, coloque-os em uma tigela e misture delicadamente.', 2, @rec_ep_069),
('Prepare o tempero com azeite e limão, regue somente na hora de servir.', 3, @rec_ep_069);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_069);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_069, 10), (@rec_ep_069, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_11, @rec_ep_069);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Salada de pepino com iogurte', 'Salada de pepino com iogurte com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:12:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 1, 1, 2, @usr_ep_21);
SET @rec_ep_070 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Pepino', '2', @rec_ep_070, 5),
('Iogurte natural', '150', @rec_ep_070, 1),
('Hortelã', '5', @rec_ep_070, 1),
('Limão', '1', @rec_ep_070, 5),
('Alho', '1', @rec_ep_070, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Higienize e seque bem pepino, iogurte natural e os vegetais da receita.', 1, @rec_ep_070),
('Corte os ingredientes, coloque-os em uma tigela e misture delicadamente.', 2, @rec_ep_070),
('Prepare o tempero com azeite e limão, regue somente na hora de servir.', 3, @rec_ep_070);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_ep_070);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_070, 10), (@rec_ep_070, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_12, @rec_ep_070);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Sopa de abóbora e gengibre', 'Sopa de abóbora e gengibre com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 1, 1, 4, @usr_ep_22);
SET @rec_ep_071 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Abóbora', '600', @rec_ep_071, 1),
('Cebola', '1', @rec_ep_071, 5),
('Gengibre', '10', @rec_ep_071, 1),
('Caldo de legumes', '700', @rec_ep_071, 3),
('Azeite', '15', @rec_ep_071, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue cebola e gengibre em uma panela com azeite até liberar aroma.', 1, @rec_ep_071),
('Adicione abóbora e o caldo, cozinhe em fogo médio até os ingredientes ficarem macios.', 2, @rec_ep_071),
('Ajuste o sal, finalize com ervas e sirva bem quente.', 3, @rec_ep_071);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_ep_071);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_071, 10), (@rec_ep_071, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_13, @rec_ep_071);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Caldo de mandioca', 'Caldo de mandioca com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:40:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 1, 1, 4, @usr_ep_23);
SET @rec_ep_072 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Mandioca', '600', @rec_ep_072, 1),
('Caldo de legumes', '700', @rec_ep_072, 3),
('Cebola', '1', @rec_ep_072, 5),
('Alho', '2', @rec_ep_072, 5),
('Cebolinha', '10', @rec_ep_072, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue caldo de legumes e cebola em uma panela com azeite até liberar aroma.', 1, @rec_ep_072),
('Adicione mandioca e o caldo, cozinhe em fogo médio até os ingredientes ficarem macios.', 2, @rec_ep_072),
('Ajuste o sal, finalize com ervas e sirva bem quente.', 3, @rec_ep_072);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_ep_072);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_072, 1), (@rec_ep_072, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_14, @rec_ep_072);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Creme de milho', 'Creme de milho com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:25:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 1, 1, 4, @usr_ep_24);
SET @rec_ep_073 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Milho', '300', @rec_ep_073, 1),
('Leite', '400', @rec_ep_073, 3),
('Cebola', '1', @rec_ep_073, 5),
('Manteiga', '20', @rec_ep_073, 1),
('Amido de milho', '15', @rec_ep_073, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue leite em uma panela com manteiga ou azeite.', 1, @rec_ep_073),
('Acrescente milho e o líquido, cozinhe até ficar macio e bata parte da mistura para dar cremosidade.', 2, @rec_ep_073),
('Volte à panela, ajuste a textura e os temperos e sirva.', 3, @rec_ep_073);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_ep_073);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_073, 10), (@rec_ep_073, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_15, @rec_ep_073);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Sopa de lentilha', 'Sopa de lentilha com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 1, 1, 5, @usr_ep_25);
SET @rec_ep_074 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Lentilha', '250', @rec_ep_074, 1),
('Cenoura', '1', @rec_ep_074, 5),
('Tomate', '2', @rec_ep_074, 5),
('Caldo de legumes', '800', @rec_ep_074, 3),
('Alho', '2', @rec_ep_074, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue cenoura e tomate em uma panela com azeite até liberar aroma.', 1, @rec_ep_074),
('Adicione lentilha e o caldo, cozinhe em fogo médio até os ingredientes ficarem macios.', 2, @rec_ep_074),
('Ajuste o sal, finalize com ervas e sirva bem quente.', 3, @rec_ep_074);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_ep_074);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_074, 10), (@rec_ep_074, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_16, @rec_ep_074);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Minestrone caseiro', 'Minestrone caseiro com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:50:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 2, 1, 5, @usr_ep_26);
SET @rec_ep_075 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Feijão branco', '150', @rec_ep_075, 1),
('Macarrão', '100', @rec_ep_075, 1),
('Cenoura', '1', @rec_ep_075, 5),
('Abobrinha', '1', @rec_ep_075, 5),
('Caldo de legumes', '900', @rec_ep_075, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue macarrão e cenoura em uma panela com azeite até liberar aroma.', 1, @rec_ep_075),
('Adicione feijão branco e o caldo, cozinhe em fogo médio até os ingredientes ficarem macios.', 2, @rec_ep_075),
('Ajuste o sal, finalize com ervas e sirva bem quente.', 3, @rec_ep_075);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_ep_075);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_075, 10), (@rec_ep_075, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_17, @rec_ep_075);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Caldo de feijão', 'Caldo de feijão com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200', NULL, 1, 1, 4, @usr_ep_27);
SET @rec_ep_076 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Feijão preto', '400', @rec_ep_076, 1),
('Cebola', '1', @rec_ep_076, 5),
('Alho', '3', @rec_ep_076, 5),
('Caldo de legumes', '400', @rec_ep_076, 3),
('Cebolinha', '10', @rec_ep_076, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue cebola e alho em uma panela com azeite até liberar aroma.', 1, @rec_ep_076),
('Adicione feijão preto e o caldo, cozinhe em fogo médio até os ingredientes ficarem macios.', 2, @rec_ep_076),
('Ajuste o sal, finalize com ervas e sirva bem quente.', 3, @rec_ep_076);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_ep_076);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_076, 1), (@rec_ep_076, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_18, @rec_ep_076);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Canja de galinha', 'Canja de galinha com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1200', NULL, 2, 1, 4, @usr_ep_28);
SET @rec_ep_077 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Peito de frango', '250', @rec_ep_077, 1),
('Arroz', '100', @rec_ep_077, 1),
('Cenoura', '1', @rec_ep_077, 5),
('Batata', '1', @rec_ep_077, 5),
('Caldo de galinha', '800', @rec_ep_077, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue arroz e cenoura em uma panela com azeite até liberar aroma.', 1, @rec_ep_077),
('Adicione peito de frango e o caldo, cozinhe em fogo médio até os ingredientes ficarem macios.', 2, @rec_ep_077),
('Ajuste o sal, finalize com ervas e sirva bem quente.', 3, @rec_ep_077);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_ep_077);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_077, 1), (@rec_ep_077, 8);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_19, @rec_ep_077);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Creme de ervilha', 'Creme de ervilha com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:40:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 1, 1, 4, @usr_ep_29);
SET @rec_ep_078 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Ervilha', '300', @rec_ep_078, 1),
('Cebola', '1', @rec_ep_078, 5),
('Alho', '2', @rec_ep_078, 5),
('Caldo de legumes', '700', @rec_ep_078, 3),
('Creme de leite', '80', @rec_ep_078, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue cebola em uma panela com manteiga ou azeite.', 1, @rec_ep_078),
('Acrescente ervilha e o líquido, cozinhe até ficar macio e bata parte da mistura para dar cremosidade.', 2, @rec_ep_078),
('Volte à panela, ajuste a textura e os temperos e sirva.', 3, @rec_ep_078);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_ep_078);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_078, 10), (@rec_ep_078, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_20, @rec_ep_078);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Sopa de tomate assado', 'Sopa de tomate assado com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=1200', NULL, 1, 1, 4, @usr_ep_30);
SET @rec_ep_079 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Tomate', '700', @rec_ep_079, 1),
('Alho', '4', @rec_ep_079, 5),
('Cebola', '1', @rec_ep_079, 5),
('Azeite', '20', @rec_ep_079, 3),
('Manjericão', '8', @rec_ep_079, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte os tomates, a cebola e o alho, disponha em uma assadeira e regue com azeite.', 1, @rec_ep_079),
('Asse a 200°C até os vegetais ficarem macios e levemente caramelizados; bata com o caldo quente.', 2, @rec_ep_079),
('Aqueça novamente, ajuste os temperos e finalize com manjericão.', 3, @rec_ep_079);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_ep_079);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_079, 10), (@rec_ep_079, 11);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_21, @rec_ep_079);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Sopa de cebola gratinada', 'Sopa de cebola gratinada com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:55:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 2, 2, 4, @usr_ep_31);
SET @rec_ep_080 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Cebola', '4', @rec_ep_080, 5),
('Caldo de legumes', '800', @rec_ep_080, 3),
('Pão francês', '2', @rec_ep_080, 5),
('Muçarela', '100', @rec_ep_080, 1),
('Manteiga', '30', @rec_ep_080, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Fatie as cebolas e cozinhe lentamente com manteiga até ficarem bem douradas.', 1, @rec_ep_080),
('Adicione o caldo e cozinhe por alguns minutos para integrar os sabores.', 2, @rec_ep_080),
('Sirva em recipientes próprios para forno com pão e queijo gratinado por cima.', 3, @rec_ep_080);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_ep_080);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_080, 10), (@rec_ep_080, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_22, @rec_ep_080);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Pão caseiro de ervas', 'Pão caseiro de ervas com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '02:00:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 1, 2, 8, @usr_ep_32);
SET @rec_ep_081 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '500', @rec_ep_081, 1),
('Água', '300', @rec_ep_081, 3),
('Fermento biológico', '10', @rec_ep_081, 1),
('Azeite', '20', @rec_ep_081, 3),
('Alecrim', '5', @rec_ep_081, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture os ingredientes secos, junte os líquidos e sove até obter uma massa lisa e elástica.', 1, @rec_ep_081),
('Cubra e deixe crescer até dobrar de volume; modele e acomode em uma forma.', 2, @rec_ep_081),
('Asse em forno preaquecido a 190°C até dourar e deixe amornar antes de fatiar.', 3, @rec_ep_081);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_081);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_081, 3), (@rec_ep_081, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_23, @rec_ep_081);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Focaccia de alecrim', 'Focaccia de alecrim com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '02:10:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 2, 2, 8, @usr_ep_33);
SET @rec_ep_082 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '450', @rec_ep_082, 1),
('Água', '300', @rec_ep_082, 3),
('Fermento biológico', '8', @rec_ep_082, 1),
('Azeite', '50', @rec_ep_082, 3),
('Alecrim', '5', @rec_ep_082, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture os ingredientes secos, junte os líquidos e sove até obter uma massa lisa e elástica.', 1, @rec_ep_082),
('Cubra e deixe crescer até dobrar de volume; modele e acomode em uma forma.', 2, @rec_ep_082),
('Asse em forno preaquecido a 190°C até dourar e deixe amornar antes de fatiar.', 3, @rec_ep_082);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_082);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_082, 3), (@rec_ep_082, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_24, @rec_ep_082);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Empada de frango', 'Empada de frango com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:00:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 2, 2, 8, @usr_ep_34);
SET @rec_ep_083 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '350', @rec_ep_083, 1),
('Manteiga', '180', @rec_ep_083, 1),
('Peito de frango', '300', @rec_ep_083, 1),
('Requeijão', '100', @rec_ep_083, 1),
('Ovo', '1', @rec_ep_083, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture a farinha com a manteiga até formar uma massa quebradiça e leve para descansar.', 1, @rec_ep_083),
('Prepare o recheio com peito de frango e requeijão, deixando-o cremoso e sem excesso de líquido.', 2, @rec_ep_083),
('Forre as forminhas, recheie, cubra com massa e asse até dourar.', 3, @rec_ep_083);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_083);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_083, 8), (@rec_ep_083, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_25, @rec_ep_083);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Pastel assado de ricota', 'Pastel assado de ricota com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 2, 1, 6, @usr_ep_35);
SET @rec_ep_084 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '250', @rec_ep_084, 1),
('Ricota', '180', @rec_ep_084, 1),
('Espinafre', '80', @rec_ep_084, 1),
('Azeite', '20', @rec_ep_084, 3),
('Ovo', '1', @rec_ep_084, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare uma massa macia com farinha e água, abra com rolo e corte discos.', 1, @rec_ep_084),
('Misture ricota e espinafre para formar o recheio e distribua no centro dos discos.', 2, @rec_ep_084),
('Feche as bordas, pincele com ovo e asse a 190°C até ficarem dourados.', 3, @rec_ep_084);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_084);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_084, 10), (@rec_ep_084, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_26, @rec_ep_084);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Bolinho de arroz assado', 'Bolinho de arroz assado com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 1, 1, 4, @usr_ep_36);
SET @rec_ep_085 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Arroz', '250', @rec_ep_085, 1),
('Ovo', '1', @rec_ep_085, 5),
('Parmesão', '40', @rec_ep_085, 1),
('Farinha de trigo', '40', @rec_ep_085, 1),
('Salsinha', '10', @rec_ep_085, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture o arroz cozido com ovo, queijo, farinha e os temperos até dar liga.', 1, @rec_ep_085),
('Modele pequenos bolinhos e distribua em uma assadeira untada.', 2, @rec_ep_085),
('Asse a 200°C, virando na metade do tempo, até dourar por igual.', 3, @rec_ep_085);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_085);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_085, 1), (@rec_ep_085, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_27, @rec_ep_085);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Croquete de milho', 'Croquete de milho com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200', NULL, 1, 2, 5, @usr_ep_37);
SET @rec_ep_086 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Milho', '250', @rec_ep_086, 1),
('Leite', '250', @rec_ep_086, 3),
('Farinha de trigo', '100', @rec_ep_086, 1),
('Manteiga', '20', @rec_ep_086, 1),
('Parmesão', '30', @rec_ep_086, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe e processe o milho com parte do leite até obter um creme.', 1, @rec_ep_086),
('Leve à panela com manteiga e farinha, mexendo até a massa soltar do fundo; deixe esfriar.', 2, @rec_ep_086),
('Modele os croquetes, empane se desejar e asse ou doure até ficarem firmes.', 3, @rec_ep_086);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_086);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_086, 10), (@rec_ep_086, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_28, @rec_ep_086);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Bruschetta de tomate', 'Bruschetta de tomate com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:15:00', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1200', NULL, 1, 1, 4, @usr_ep_38);
SET @rec_ep_087 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Pão francês', '1', @rec_ep_087, 5),
('Tomate', '2', @rec_ep_087, 5),
('Alho', '1', @rec_ep_087, 5),
('Manjericão', '5', @rec_ep_087, 1),
('Azeite', '20', @rec_ep_087, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Fatie o pão e doure levemente as fatias no forno ou na frigideira.', 1, @rec_ep_087),
('Misture tomate, alho e manjericão com azeite.', 2, @rec_ep_087),
('Distribua a mistura sobre o pão e sirva imediatamente.', 3, @rec_ep_087);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_087);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_087, 10), (@rec_ep_087, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_29, @rec_ep_087);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Dadinho de tapioca', 'Dadinho de tapioca com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 2, 1, 6, @usr_ep_39);
SET @rec_ep_088 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Tapioca', '250', @rec_ep_088, 1),
('Queijo coalho', '250', @rec_ep_088, 1),
('Leite', '500', @rec_ep_088, 3),
('Orégano', '3', @rec_ep_088, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Aqueça o leite e despeje sobre a tapioca, misturando até hidratar.', 1, @rec_ep_088),
('Incorpore o queijo ralado, tempere e espalhe em uma forma forrada.', 2, @rec_ep_088),
('Leve à geladeira até firmar, corte em cubos e doure no forno ou na air fryer.', 3, @rec_ep_088);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_088);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_088, 16), (@rec_ep_088, 17);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_01, @rec_ep_088);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Esfiha de carne', 'Esfiha de carne com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:20:00', 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=1200', NULL, 2, 2, 8, @usr_ep_40);
SET @rec_ep_089 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '500', @rec_ep_089, 1),
('Carne moída', '300', @rec_ep_089, 1),
('Tomate', '1', @rec_ep_089, 5),
('Cebola', '1', @rec_ep_089, 5),
('Fermento biológico', '10', @rec_ep_089, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture farinha, fermento, água e sal; sove até a massa ficar lisa e deixe crescer.', 1, @rec_ep_089),
('Prepare o recheio com carne moída, tomate e os temperos.', 2, @rec_ep_089),
('Abra porções da massa, recheie, modele e asse a 200°C até dourar.', 3, @rec_ep_089);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_089);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_089, 7), (@rec_ep_089, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_02, @rec_ep_089);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Pão de batata recheado', 'Pão de batata recheado com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:30:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 2, 2, 8, @usr_ep_41);
SET @rec_ep_090 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Batata', '250', @rec_ep_090, 1),
('Farinha de trigo', '400', @rec_ep_090, 1),
('Leite', '100', @rec_ep_090, 3),
('Fermento biológico', '10', @rec_ep_090, 1),
('Muçarela', '120', @rec_ep_090, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture os ingredientes secos, junte os líquidos e sove até obter uma massa lisa e elástica.', 1, @rec_ep_090),
('Cubra e deixe crescer até dobrar de volume; modele e acomode em uma forma.', 2, @rec_ep_090),
('Asse em forno preaquecido a 190°C até dourar e deixe amornar antes de fatiar.', 3, @rec_ep_090);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_ep_090);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_090, 8), (@rec_ep_090, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_03, @rec_ep_090);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Bolo de cenoura com cacau', 'Bolo de cenoura com cacau com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:55:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 1, 1, 10, @usr_ep_42);
SET @rec_ep_091 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Cenoura', '3', @rec_ep_091, 5),
('Ovo', '3', @rec_ep_091, 5),
('Farinha de trigo', '250', @rec_ep_091, 1),
('Açúcar', '180', @rec_ep_091, 1),
('Cacau em pó', '40', @rec_ep_091, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata os ingredientes úmidos e incorpore os ingredientes secos até obter uma massa homogênea.', 1, @rec_ep_091),
('Despeje em forma untada e enfarinhada, sem ultrapassar dois terços da altura.', 2, @rec_ep_091),
('Asse a 180°C até que um palito inserido no centro saia limpo; espere amornar.', 3, @rec_ep_091);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_ep_091);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_091, 4), (@rec_ep_091, 17);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_04, @rec_ep_091);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Brownie de chocolate amargo', 'Brownie de chocolate amargo com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:40:00', 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=1200', NULL, 2, 1, 9, @usr_ep_43);
SET @rec_ep_092 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Chocolate amargo', '200', @rec_ep_092, 1),
('Manteiga', '120', @rec_ep_092, 1),
('Ovo', '3', @rec_ep_092, 5),
('Açúcar', '160', @rec_ep_092, 1),
('Farinha de trigo', '90', @rec_ep_092, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Derreta o chocolate com a manteiga e misture até ficar brilhante.', 1, @rec_ep_092),
('Incorpore os ovos e o açúcar; adicione a farinha sem bater em excesso.', 2, @rec_ep_092),
('Asse em forma forrada a 180°C até formar uma casquinha e mantenha o centro úmido.', 3, @rec_ep_092);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_ep_092);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_092, 4), (@rec_ep_092, 19);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_05, @rec_ep_092);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Pudim de leite', 'Pudim de leite com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:20:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 2, 2, 8, @usr_ep_44);
SET @rec_ep_093 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Leite condensado', '395', @rec_ep_093, 1),
('Leite', '300', @rec_ep_093, 3),
('Ovo', '3', @rec_ep_093, 5),
('Açúcar', '120', @rec_ep_093, 1),
('Água', '50', @rec_ep_093, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare uma calda com açúcar e água e espalhe no fundo de uma forma.', 1, @rec_ep_093),
('Bata leite condensado, leite e ovos apenas até misturar; despeje na forma.', 2, @rec_ep_093),
('Asse em banho-maria até firmar, deixe esfriar e leve à geladeira antes de desenformar.', 3, @rec_ep_093);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_ep_093);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_093, 4), (@rec_ep_093, 17);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_06, @rec_ep_093);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Cheesecake com goiabada', 'Cheesecake com goiabada com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '01:00:00', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1200', NULL, 3, 2, 10, @usr_ep_45);
SET @rec_ep_094 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Biscoito maisena', '200', @rec_ep_094, 1),
('Manteiga', '90', @rec_ep_094, 1),
('Cream cheese', '400', @rec_ep_094, 1),
('Ovo', '2', @rec_ep_094, 5),
('Goiabada', '180', @rec_ep_094, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Triture os biscoitos e misture com manteiga; pressione no fundo de uma forma.', 1, @rec_ep_094),
('Bata o cream cheese com os ovos e distribua sobre a base.', 2, @rec_ep_094),
('Asse em temperatura moderada, esfrie completamente e finalize com a cobertura de goiabada.', 3, @rec_ep_094);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_ep_094);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_094, 4), (@rec_ep_094, 19);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_07, @rec_ep_094);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Cookies de chocolate', 'Cookies de chocolate com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:30:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 2, 1, 12, @usr_ep_46);
SET @rec_ep_095 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '220', @rec_ep_095, 1),
('Manteiga', '100', @rec_ep_095, 1),
('Açúcar mascavo', '100', @rec_ep_095, 1),
('Ovo', '1', @rec_ep_095, 5),
('Chocolate', '120', @rec_ep_095, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata manteiga e açúcares até formar um creme; incorpore o ovo.', 1, @rec_ep_095),
('Adicione a farinha e o chocolate, misturando somente até a massa ficar uniforme.', 2, @rec_ep_095),
('Modele porções e asse a 180°C até as bordas ficarem levemente douradas.', 3, @rec_ep_095);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_ep_095);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_095, 4), (@rec_ep_095, 27);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_08, @rec_ep_095);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Crumble de maçã e canela', 'Crumble de maçã e canela com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?w=1200', NULL, 1, 1, 6, @usr_ep_47);
SET @rec_ep_096 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Maçã', '4', @rec_ep_096, 5),
('Aveia', '80', @rec_ep_096, 1),
('Farinha de trigo', '80', @rec_ep_096, 1),
('Manteiga', '60', @rec_ep_096, 1),
('Canela em pó', '4', @rec_ep_096, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte as maçãs e distribua em um refratário com canela.', 1, @rec_ep_096),
('Misture aveia, farinha e manteiga com as pontas dos dedos até formar uma farofa.', 2, @rec_ep_096),
('Cubra as frutas e asse a 190°C até a superfície dourar e as maçãs amaciarem.', 3, @rec_ep_096);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_ep_096);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_096, 4), (@rec_ep_096, 10);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_09, @rec_ep_096);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Arroz-doce cremoso', 'Arroz-doce cremoso com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:45:00', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=1200', NULL, 1, 1, 6, @usr_ep_48);
SET @rec_ep_097 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Arroz', '150', @rec_ep_097, 1),
('Leite', '700', @rec_ep_097, 3),
('Açúcar', '80', @rec_ep_097, 1),
('Canela em pau', '1', @rec_ep_097, 5),
('Leite condensado', '100', @rec_ep_097, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Lave o arroz e cozinhe com água até começar a ficar macio.', 1, @rec_ep_097),
('Adicione o leite e o açúcar, mexendo em fogo baixo até atingir cremosidade.', 2, @rec_ep_097),
('Finalize com leite condensado e canela; sirva morno ou gelado.', 3, @rec_ep_097);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_ep_097);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_097, 4), (@rec_ep_097, 17);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_10, @rec_ep_097);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Cocada de forno', 'Cocada de forno com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:35:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 2, 1, 8, @usr_ep_49);
SET @rec_ep_098 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Coco ralado', '200', @rec_ep_098, 1),
('Leite condensado', '200', @rec_ep_098, 1),
('Ovo', '2', @rec_ep_098, 5),
('Açúcar', '50', @rec_ep_098, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture o coco ralado, o leite condensado, os ovos e o açúcar.', 1, @rec_ep_098),
('Distribua a mistura em pequenas porções em uma assadeira untada.', 2, @rec_ep_098),
('Asse a 180°C até dourar nas bordas e deixe esfriar antes de servir.', 3, @rec_ep_098);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_ep_098);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_098, 4), (@rec_ep_098, 19);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_11, @rec_ep_098);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Mousse de maracujá', 'Mousse de maracujá com ingredientes acessíveis, temperos equilibrados e preparo explicado em etapas para facilitar a rotina na cozinha.', '00:15:00', 'https://images.unsplash.com/photo-1482049016688-2d3e1b311543?w=1200', NULL, 1, 1, 6, @usr_ep_01);
SET @rec_ep_099 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Maracujá', '2', @rec_ep_099, 5),
('Leite condensado', '395', @rec_ep_099, 1),
('Creme de leite', '200', @rec_ep_099, 1),
('Gelatina sem sabor', '12', @rec_ep_099, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Hidrate a gelatina conforme as instruções da embalagem.', 1, @rec_ep_099),
('Bata a polpa de maracujá com o leite condensado e o creme de leite; incorpore a gelatina.', 2, @rec_ep_099),
('Distribua em taças e leve à geladeira até ficar firme.', 3, @rec_ep_099);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_ep_099);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_099, 4), (@rec_ep_099, 2);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_12, @rec_ep_099);


-- ============================================================================
-- NOVAS RECEITAS PARA COBRIR AS CATEGORIAS E UNIDADES DE MEDIDA ADICIONADAS
-- Categorias: 9=Bolos e tortas, 10=Salgados, 11=Molho, 12=Pães,
-- 13=Fitness, 14=Vegetarianas, 15=Veganas, 16=Petiscos, 17=Bebida.
-- Unidades novas: 6=xícara, 7=colher de sopa, 8=colher de chá, 9=fatia.
-- São 18 receitas, duas para cada uma das nove categorias novas.
-- ============================================================================

-- CATEGORIA 9: BOLOS E TORTAS
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Bolo de cenoura com cobertura', 'Bolo de cenoura fofinho com cobertura simples de chocolate, ideal para o café da tarde.', '00:50:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 1, 1, 8, @usr_ep_15);
SET @rec_ep_100 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '2', @rec_ep_100, 6),
('Açúcar', '1', @rec_ep_100, 6),
('Cenoura', '3', @rec_ep_100, 5),
('Ovo', '3', @rec_ep_100, 5),
('Óleo', '1/2', @rec_ep_100, 6),
('Chocolate em pó', '3', @rec_ep_100, 7),
('Leite', '3', @rec_ep_100, 7);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata no liquidificador as cenouras, os ovos e o óleo até formar uma mistura uniforme.', 1, @rec_ep_100),
('Transfira para uma tigela, acrescente o açúcar e a farinha e misture até incorporar.', 2, @rec_ep_100),
('Adicione o fermento e misture delicadamente. Coloque em forma untada.', 3, @rec_ep_100),
('Asse a 180 graus por cerca de 35 minutos. Para a cobertura, aqueça o chocolate em pó com o leite e espalhe sobre o bolo.', 4, @rec_ep_100);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (9, @rec_ep_100);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_100, 3), (@rec_ep_100, 4), (@rec_ep_100, 17);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_23, @rec_ep_100);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Torta simples de maçã', 'Torta caseira de maçã com uma camada crocante e aroma de canela.', '00:55:00', 'https://images.unsplash.com/photo-1519915028121-7d3463d20b13?w=1200', NULL, 2, 2, 6, @usr_ep_03);
SET @rec_ep_101 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Maçã', '4', @rec_ep_101, 5),
('Farinha de trigo', '1', @rec_ep_101, 6),
('Aveia', '1/2', @rec_ep_101, 6),
('Manteiga', '3', @rec_ep_101, 7),
('Açúcar', '2', @rec_ep_101, 7),
('Canela em pó', '1', @rec_ep_101, 8),
('Ovo', '1', @rec_ep_101, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte as maçãs em fatias finas e misture com a canela e uma colher de açúcar.', 1, @rec_ep_101),
('Misture a farinha, a aveia, a manteiga, o ovo e o restante do açúcar até formar uma massa.', 2, @rec_ep_101),
('Forre uma forma com a massa, distribua as maçãs e asse a 180 graus por cerca de 35 minutos.', 3, @rec_ep_101);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (9, @rec_ep_101);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_101, 4), (@rec_ep_101, 19), (@rec_ep_101, 3);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_28, @rec_ep_101);

-- CATEGORIA 10: SALGADOS
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Empadinha cremosa de frango', 'Empadinhas assadas com massa leve e recheio cremoso de frango desfiado.', '00:55:00', 'https://images.unsplash.com/photo-1601050690597-df0568f70950?w=1200', NULL, 2, 2, 8, @usr_ep_13);
SET @rec_ep_102 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '2', @rec_ep_102, 6),
('Manteiga', '4', @rec_ep_102, 7),
('Frango desfiado', '1', @rec_ep_102, 6),
('Requeijão', '2', @rec_ep_102, 7),
('Ovo', '1', @rec_ep_102, 5),
('Cebola', '1', @rec_ep_102, 5),
('Sal', '3', @rec_ep_102, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture a farinha com a manteiga e o ovo até formar uma massa homogênea. Reserve.', 1, @rec_ep_102),
('Refogue a cebola, junte o frango desfiado e misture o requeijão até formar um recheio cremoso.', 2, @rec_ep_102),
('Forre forminhas com a massa, coloque o recheio e cubra com uma pequena porção de massa.', 3, @rec_ep_102),
('Asse em forno preaquecido a 180 graus até as empadinhas ficarem douradas.', 4, @rec_ep_102);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (10, @rec_ep_102);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_102, 5), (@rec_ep_102, 8), (@rec_ep_102, 17);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_12, @rec_ep_102);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Bolinho assado de queijo', 'Bolinho de queijo fácil de preparar e assado no forno, ótimo para servir como lanche.', '00:30:00', 'https://images.unsplash.com/photo-1608039829572-78524f79c4c7?w=1200', NULL, 1, 1, 6, @usr_ep_07);
SET @rec_ep_103 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Queijo muçarela ralado', '1', @rec_ep_103, 6),
('Farinha de trigo', '1/2', @rec_ep_103, 6),
('Ovo', '1', @rec_ep_103, 5),
('Leite', '3', @rec_ep_103, 7),
('Orégano', '1', @rec_ep_103, 8),
('Fermento químico', '5', @rec_ep_103, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture o queijo, a farinha, o ovo e o leite em uma tigela.', 1, @rec_ep_103),
('Acrescente o orégano e o fermento e misture até obter uma massa moldável.', 2, @rec_ep_103),
('Modele bolinhas, distribua em uma assadeira e asse a 180 graus até dourar.', 3, @rec_ep_103);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (10, @rec_ep_103);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_103, 5), (@rec_ep_103, 3), (@rec_ep_103, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_28, @rec_ep_103);

-- CATEGORIA 11: MOLHO
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Molho pesto de manjericão', 'Molho pesto aromático feito com manjericão, azeite e queijo, ideal para massas e sanduíches.', '00:15:00', 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=1200', NULL, 2, 1, 4, @usr_ep_02);
SET @rec_ep_104 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Manjericão', '1', @rec_ep_104, 6),
('Azeite de oliva', '4', @rec_ep_104, 7),
('Queijo parmesão ralado', '1/2', @rec_ep_104, 6),
('Castanha-de-caju', '2', @rec_ep_104, 7),
('Alho', '1', @rec_ep_104, 5),
('Sal', '2', @rec_ep_104, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Lave e seque bem as folhas de manjericão.', 1, @rec_ep_104),
('Coloque o manjericão, o alho, a castanha e o parmesão em um processador.', 2, @rec_ep_104),
('Adicione o azeite aos poucos e processe até obter um molho cremoso. Ajuste o sal.', 3, @rec_ep_104);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (11, @rec_ep_104);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_104, 10), (@rec_ep_104, 24), (@rec_ep_104, 3);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_19, @rec_ep_104);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Molho de iogurte com ervas', 'Molho fresco e rápido de iogurte com limão e ervas, perfeito para saladas e sanduíches.', '00:10:00', 'https://images.unsplash.com/photo-1472476443507-c7a5948772fc?w=1200', NULL, 1, 1, 4, @usr_ep_05);
SET @rec_ep_105 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Iogurte natural', '1', @rec_ep_105, 6),
('Suco de limão', '1', @rec_ep_105, 7),
('Mostarda', '1', @rec_ep_105, 8),
('Salsinha', '2', @rec_ep_105, 7),
('Azeite de oliva', '1', @rec_ep_105, 7),
('Sal', '2', @rec_ep_105, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Coloque o iogurte em uma tigela e misture com o suco de limão.', 1, @rec_ep_105),
('Acrescente a mostarda, a salsinha e o azeite.', 2, @rec_ep_105),
('Tempere com sal, misture bem e mantenha refrigerado até servir.', 3, @rec_ep_105);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (11, @rec_ep_105);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_105, 3), (@rec_ep_105, 10), (@rec_ep_105, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_25, @rec_ep_105);

-- CATEGORIA 12: PÃES
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Pão de frigideira rápido', 'Pão individual de frigideira, feito com poucos ingredientes e pronto em poucos minutos.', '00:15:00', 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=1200', NULL, 1, 1, 2, @usr_ep_21);
SET @rec_ep_106 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '1', @rec_ep_106, 6),
('Iogurte natural', '3', @rec_ep_106, 7),
('Fermento químico', '1', @rec_ep_106, 8),
('Ovo', '1', @rec_ep_106, 5),
('Sal', '2', @rec_ep_106, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture a farinha, o iogurte, o ovo e o sal até formar uma massa macia.', 1, @rec_ep_106),
('Acrescente o fermento e misture delicadamente.', 2, @rec_ep_106),
('Abra a massa em formato de disco e cozinhe em frigideira antiaderente, em fogo baixo, dos dois lados.', 3, @rec_ep_106);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (12, @rec_ep_106);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_106, 2), (@rec_ep_106, 3), (@rec_ep_106, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_07, @rec_ep_106);

-- CATEGORIA 13: FITNESS
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Panqueca proteica de banana', 'Panqueca simples com banana, ovos e aveia, uma opção prática para o café da manhã ou lanche.', '00:15:00', 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=1200', NULL, 1, 1, 2, @usr_ep_19);
SET @rec_ep_108 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Banana', '1', @rec_ep_108, 5),
('Ovo', '2', @rec_ep_108, 5),
('Aveia', '1/2', @rec_ep_108, 6),
('Iogurte natural', '2', @rec_ep_108, 7),
('Canela em pó', '1', @rec_ep_108, 8);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Amasse a banana e misture com os ovos e a aveia.', 1, @rec_ep_108),
('Acrescente a canela e misture até formar uma massa uniforme.', 2, @rec_ep_108),
('Cozinhe pequenas porções em frigideira antiaderente dos dois lados e sirva com iogurte.', 3, @rec_ep_108);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (13, @rec_ep_108);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_108, 2), (@rec_ep_108, 13), (@rec_ep_108, 15), (@rec_ep_108, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_22, @rec_ep_108);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Muffin de ovos com legumes', 'Muffins assados de ovos com espinafre e tomate, fáceis de porcionar e levar na rotina.', '00:30:00', 'https://images.unsplash.com/photo-1525351484163-7529414344d8?w=1200', NULL, 2, 1, 4, @usr_ep_05);
SET @rec_ep_109 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Ovo', '4', @rec_ep_109, 5),
('Espinafre', '1/2', @rec_ep_109, 6),
('Tomate', '1', @rec_ep_109, 5),
('Queijo muçarela', '2', @rec_ep_109, 9),
('Leite', '2', @rec_ep_109, 7),
('Sal', '2', @rec_ep_109, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata os ovos com o leite e o sal.', 1, @rec_ep_109),
('Misture o espinafre picado e o tomate em cubos.', 2, @rec_ep_109),
('Distribua em formas pequenas, coloque o queijo e asse a 180 graus até firmar.', 3, @rec_ep_109);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (13, @rec_ep_109);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_109, 12), (@rec_ep_109, 13), (@rec_ep_109, 15);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_22, @rec_ep_109);

-- CATEGORIA 14: VEGETARIANAS
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Quibe vegetariano de abóbora', 'Quibe assado de abóbora com trigo e hortelã, uma alternativa sem carne para o almoço ou jantar.', '00:55:00', 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=1200', NULL, 1, 2, 6, @usr_ep_11);
SET @rec_ep_110 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Abóbora cozida', '2', @rec_ep_110, 6),
('Trigo para quibe', '1', @rec_ep_110, 6),
('Cebola', '1', @rec_ep_110, 5),
('Azeite de oliva', '2', @rec_ep_110, 7),
('Hortelã', '1', @rec_ep_110, 7),
('Sal', '4', @rec_ep_110, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Hidrate o trigo para quibe em água e escorra bem.', 1, @rec_ep_110),
('Amasse a abóbora e misture com o trigo, a cebola picada, a hortelã e o azeite.', 2, @rec_ep_110),
('Tempere com sal, espalhe em um refratário untado e asse a 200 graus até dourar.', 3, @rec_ep_110);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (14, @rec_ep_110);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_110, 10), (@rec_ep_110, 12), (@rec_ep_110, 23);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_17, @rec_ep_110);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Risoto vegetariano de cogumelos', 'Risoto cremoso preparado com cogumelos e caldo de legumes, sem ingredientes de origem animal na base do preparo.', '00:40:00', 'https://images.unsplash.com/photo-1476124369491-e7addf5db371?w=1200', NULL, 2, 2, 4, @usr_ep_11);
SET @rec_ep_111 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Arroz arbóreo', '1', @rec_ep_111, 6),
('Cogumelo', '1', @rec_ep_111, 6),
('Caldo de legumes', '3', @rec_ep_111, 6),
('Cebola', '1', @rec_ep_111, 5),
('Azeite de oliva', '1', @rec_ep_111, 7),
('Sal', '3', @rec_ep_111, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Aqueça o caldo de legumes e mantenha-o quente em uma panela separada.', 1, @rec_ep_111),
('Refogue a cebola no azeite, acrescente os cogumelos e depois o arroz arbóreo.', 2, @rec_ep_111),
('Adicione o caldo aos poucos, mexendo até o arroz ficar macio e cremoso. Ajuste o sal.', 3, @rec_ep_111);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (14, @rec_ep_111);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_111, 10), (@rec_ep_111, 12), (@rec_ep_111, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_17, @rec_ep_111);

-- CATEGORIA 15: VEGANAS
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Hambúrguer vegano de lentilha', 'Hambúrguer vegetal de lentilha e aveia, temperado e preparado na frigideira.', '00:35:00', 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=1200', NULL, 1, 1, 4, @usr_ep_11);
SET @rec_ep_112 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Lentilha cozida', '1', @rec_ep_112, 6),
('Aveia', '1/2', @rec_ep_112, 6),
('Cebola', '1/2', @rec_ep_112, 5),
('Azeite de oliva', '1', @rec_ep_112, 7),
('Cominho em pó', '1', @rec_ep_112, 8),
('Sal', '3', @rec_ep_112, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Amasse a lentilha cozida com um garfo, deixando alguns grãos inteiros.', 1, @rec_ep_112),
('Misture a aveia, a cebola picada, o cominho e o sal até conseguir modelar.', 2, @rec_ep_112),
('Modele os hambúrgueres e doure em frigideira com azeite dos dois lados.', 3, @rec_ep_112);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (15, @rec_ep_112);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_112, 11), (@rec_ep_112, 12), (@rec_ep_112, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_17, @rec_ep_112);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Creme vegano de abóbora', 'Sopa cremosa de abóbora com leite de coco e gengibre, sem ingredientes de origem animal.', '00:35:00', 'https://images.unsplash.com/photo-1547592180-85f173990554?w=1200', NULL, 1, 1, 4, @usr_ep_01);
SET @rec_ep_113 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Abóbora', '3', @rec_ep_113, 6),
('Leite de coco', '1', @rec_ep_113, 6),
('Cebola', '1', @rec_ep_113, 5),
('Gengibre ralado', '1', @rec_ep_113, 8),
('Azeite de oliva', '1', @rec_ep_113, 7),
('Sal', '3', @rec_ep_113, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue a cebola no azeite e acrescente a abóbora em cubos.', 1, @rec_ep_113),
('Cubra com água e cozinhe até a abóbora ficar macia.', 2, @rec_ep_113),
('Bata até formar um creme, volte à panela, acrescente o leite de coco e o gengibre e aqueça.', 3, @rec_ep_113);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (15, @rec_ep_113);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_113, 11), (@rec_ep_113, 12), (@rec_ep_113, 3);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_17, @rec_ep_113);

-- CATEGORIA 16: PETISCOS
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Batata rústica na air fryer', 'Batatas rústicas temperadas com páprica e ervas, crocantes por fora e macias por dentro.', '00:30:00', 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=1200', NULL, 1, 1, 4, @usr_ep_04);
SET @rec_ep_114 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Batata', '4', @rec_ep_114, 5),
('Azeite de oliva', '1', @rec_ep_114, 7),
('Páprica doce', '1', @rec_ep_114, 8),
('Alecrim', '1', @rec_ep_114, 8),
('Sal', '3', @rec_ep_114, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Lave as batatas e corte em gomos, mantendo a casca.', 1, @rec_ep_114),
('Misture com azeite, páprica, alecrim e sal.', 2, @rec_ep_114),
('Coloque na air fryer a 200 graus por cerca de 20 minutos, mexendo na metade do tempo.', 3, @rec_ep_114);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (16, @rec_ep_114);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_114, 29), (@rec_ep_114, 3), (@rec_ep_114, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_21, @rec_ep_114);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Bruschetta de tomate', 'Petisco italiano com fatias de pão tostado, tomate temperado e manjericão fresco.', '00:20:00', 'https://images.unsplash.com/photo-1520201163981-8cc95007dd2a?w=1200', NULL, 1, 1, 4, @usr_ep_02);
SET @rec_ep_115 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Pão italiano', '8', @rec_ep_115, 9),
('Tomate', '2', @rec_ep_115, 5),
('Azeite de oliva', '2', @rec_ep_115, 7),
('Alho', '1', @rec_ep_115, 5),
('Manjericão', '1', @rec_ep_115, 7),
('Sal', '2', @rec_ep_115, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte o pão em fatias e doure levemente no forno ou em uma frigideira.', 1, @rec_ep_115),
('Pique os tomates e misture com azeite, manjericão e sal.', 2, @rec_ep_115),
('Esfregue o alho no pão tostado e distribua a mistura de tomate por cima.', 3, @rec_ep_115);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (16, @rec_ep_115);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_115, 5), (@rec_ep_115, 24), (@rec_ep_115, 3);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_21, @rec_ep_115);

-- CATEGORIA 17: BEBIDA
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario)
VALUES ('Vitamina de morango e banana', 'Bebida cremosa de morango e banana, simples de preparar e ótima para o café da manhã.', '00:10:00', 'https://images.unsplash.com/photo-1544145945-f90425340c7e?w=1200', NULL, 1, 1, 2, @usr_ep_09);
SET @rec_ep_116 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Morango', '1', @rec_ep_116, 6),
('Banana', '1', @rec_ep_116, 5),
('Leite', '250', @rec_ep_116, 3),
('Mel', '1', @rec_ep_116, 7);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Lave os morangos e descasque a banana.', 1, @rec_ep_116),
('Coloque as frutas, o leite e o mel no liquidificador.', 2, @rec_ep_116),
('Bata até ficar cremoso e sirva em seguida.', 3, @rec_ep_116);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (17, @rec_ep_116);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_ep_116, 2), (@rec_ep_116, 3), (@rec_ep_116, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_27, @rec_ep_116);

-- ============================================================================
-- 51 NOVAS RECEITAS: 3 PARA CADA UMA DAS 17 CATEGORIAS EXISTENTES
-- Fotos distintas por receita; unidades usadas: 1=g, 3=ml, 5=un, 6=xícara, 7=colher de sopa, 8=colher de chá, 9=fatia.
-- ============================================================================
INSERT INTO tbl_catalogo_ingredientes (ingrediente)
SELECT novos.ingrediente FROM (
    SELECT 'Abobrinha' AS ingrediente
    UNION ALL SELECT 'Abóbora'
    UNION ALL SELECT 'Alecrim'
    UNION ALL SELECT 'Alface'
    UNION ALL SELECT 'Alho'
    UNION ALL SELECT 'Alho-poró'
    UNION ALL SELECT 'Amora'
    UNION ALL SELECT 'Arroz'
    UNION ALL SELECT 'Arroz arbóreo'
    UNION ALL SELECT 'Arroz integral'
    UNION ALL SELECT 'Aveia'
    UNION ALL SELECT 'Azeite'
    UNION ALL SELECT 'Açúcar'
    UNION ALL SELECT 'Bacalhau dessalgado'
    UNION ALL SELECT 'Banana'
    UNION ALL SELECT 'Batata'
    UNION ALL SELECT 'Batata-doce'
    UNION ALL SELECT 'Berinjela'
    UNION ALL SELECT 'Biscoito maisena'
    UNION ALL SELECT 'Brócolis'
    UNION ALL SELECT 'Caldo de legumes'
    UNION ALL SELECT 'Canela em pó'
    UNION ALL SELECT 'Carne bovina'
    UNION ALL SELECT 'Castanha-de-caju'
    UNION ALL SELECT 'Cebola'
    UNION ALL SELECT 'Cebola roxa'
    UNION ALL SELECT 'Cenoura'
    UNION ALL SELECT 'Chocolate meio amargo'
    UNION ALL SELECT 'Chá preto'
    UNION ALL SELECT 'Cominho'
    UNION ALL SELECT 'Cream cheese'
    UNION ALL SELECT 'Creme de leite'
    UNION ALL SELECT 'Curry'
    UNION ALL SELECT 'Espinafre'
    UNION ALL SELECT 'Farinha de trigo'
    UNION ALL SELECT 'Farinha integral'
    UNION ALL SELECT 'Fermento biológico seco'
    UNION ALL SELECT 'Fermento químico'
    UNION ALL SELECT 'Frango'
    UNION ALL SELECT 'Frutas vermelhas'
    UNION ALL SELECT 'Fubá'
    UNION ALL SELECT 'Gelo'
    UNION ALL SELECT 'Gengibre'
    UNION ALL SELECT 'Granola'
    UNION ALL SELECT 'Grão-de-bico'
    UNION ALL SELECT 'Iogurte natural'
    UNION ALL SELECT 'Laranja'
    UNION ALL SELECT 'Leite'
    UNION ALL SELECT 'Leite condensado'
    UNION ALL SELECT 'Leite de coco'
    UNION ALL SELECT 'Leite em pó'
    UNION ALL SELECT 'Lentilha'
    UNION ALL SELECT 'Limão'
    UNION ALL SELECT 'Macarrão para yakisoba'
    UNION ALL SELECT 'Mandioca'
    UNION ALL SELECT 'Mandioquinha'
    UNION ALL SELECT 'Manga'
    UNION ALL SELECT 'Manjericão'
    UNION ALL SELECT 'Manteiga'
    UNION ALL SELECT 'Maracujá'
    UNION ALL SELECT 'Mel'
    UNION ALL SELECT 'Melancia'
    UNION ALL SELECT 'Mirtilo'
    UNION ALL SELECT 'Molho shoyu'
    UNION ALL SELECT 'Morango'
    UNION ALL SELECT 'Muçarela de búfala'
    UNION ALL SELECT 'Nhoque'
    UNION ALL SELECT 'Orégano'
    UNION ALL SELECT 'Ovo'
    UNION ALL SELECT 'Parmesão'
    UNION ALL SELECT 'Peito de frango'
    UNION ALL SELECT 'Penne'
    UNION ALL SELECT 'Pepino'
    UNION ALL SELECT 'Pimenta-do-reino'
    UNION ALL SELECT 'Páprica doce'
    UNION ALL SELECT 'Pão de forma'
    UNION ALL SELECT 'Pão de hambúrguer'
    UNION ALL SELECT 'Pêssego'
    UNION ALL SELECT 'Queijo coalho'
    UNION ALL SELECT 'Queijo minas'
    UNION ALL SELECT 'Queijo muçarela'
    UNION ALL SELECT 'Queijo parmesão'
    UNION ALL SELECT 'Quinoa'
    UNION ALL SELECT 'Repolho'
    UNION ALL SELECT 'Requeijão'
    UNION ALL SELECT 'Ricota'
    UNION ALL SELECT 'Sal'
    UNION ALL SELECT 'Salsinha'
    UNION ALL SELECT 'Tapioca granulada'
    UNION ALL SELECT 'Tofu'
    UNION ALL SELECT 'Tomate'
    UNION ALL SELECT 'Tomate-cereja'
    UNION ALL SELECT 'Vinagre'
    UNION ALL SELECT 'Água'
    UNION ALL SELECT 'Água gelada'
    UNION ALL SELECT 'Água morna'
    UNION ALL SELECT 'Óleo'
) AS novos
WHERE NOT EXISTS (
    SELECT 1 FROM tbl_catalogo_ingredientes atual
    WHERE LOWER(atual.ingrediente) = LOWER(novos.ingrediente)
);

-- CATEGORIA 1: Omelete de tomate e queijo
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Omelete de tomate e queijo', 'Omelete macia com tomate fresco e queijo derretido, preparada em poucos minutos.', '00:15:00', 'https://images.unsplash.com/photo-1513442542250-854d436a73f2?auto=format&fit=crop&w=1200', NULL, 1, 1, 2, @usr_ep_01);
SET @rec_nova_001 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Ovo', '2', @rec_nova_001, 5),
('Tomate', '1', @rec_nova_001, 5),
('Queijo minas', '40', @rec_nova_001, 1),
('Azeite', '5', @rec_nova_001, 3),
('Orégano', '2', @rec_nova_001, 8),
('Sal', '2', @rec_nova_001, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata os ovos com uma pitada de sal e misture o tomate picado.', 1, @rec_nova_001),
('Aqueça o azeite em uma frigideira, despeje os ovos e distribua o queijo e o orégano.', 2, @rec_nova_001),
('Cozinhe em fogo baixo até firmar, dobre ao meio e sirva.', 3, @rec_nova_001);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_nova_001);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_001, 2), (@rec_nova_001, 3), (@rec_nova_001, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_01, @rec_nova_001);

-- CATEGORIA 1: Iogurte com granola e frutas
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Iogurte com granola e frutas', 'Tigela de iogurte natural com granola crocante e frutas frescas para um café da manhã prático.', '00:10:00', 'https://snapcalorie-webflow-website.s3.us-east-2.amazonaws.com/media/food_pics_v2/medium/yogurt_with_granola_and_fruits.jpg', NULL, 1, 1, 2, @usr_ep_02);
SET @rec_nova_002 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Iogurte natural', '170', @rec_nova_002, 1),
('Granola', '40', @rec_nova_002, 1),
('Morango', '5', @rec_nova_002, 5),
('Banana', '1', @rec_nova_002, 5),
('Mel', '10', @rec_nova_002, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Lave os morangos e corte-os em pedaços; fatie a banana.', 1, @rec_nova_002),
('Coloque o iogurte em uma tigela e distribua a granola por cima.', 2, @rec_nova_002),
('Finalize com as frutas e o mel e sirva imediatamente.', 3, @rec_nova_002);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_nova_002);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_002, 2), (@rec_nova_002, 12), (@rec_nova_002, 13);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_01, @rec_nova_002);

-- CATEGORIA 1: Waffle de banana e mel
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Waffle de banana e mel', 'Waffles dourados acompanhados de banana fatiada e mel, com massa simples feita em casa.', '00:25:00', 'https://www.sabornamesa.com.br/media/k2/items/cache/9af1826b772c4d0c3b40cc25c52f7637_L.jpg', NULL, 2, 1, 4, @usr_ep_03);
SET @rec_nova_003 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '160', @rec_nova_003, 1),
('Leite', '180', @rec_nova_003, 3),
('Ovo', '1', @rec_nova_003, 5),
('Banana', '1', @rec_nova_003, 5),
('Fermento químico', '5', @rec_nova_003, 1),
('Mel', '1', @rec_nova_003, 7);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture a farinha, o fermento, o leite e o ovo até formar uma massa homogênea.', 1, @rec_nova_003),
('Aqueça a máquina de waffle e despeje uma porção da massa, sem preencher até a borda.', 2, @rec_nova_003),
('Asse até dourar e sirva com banana fatiada e mel.', 3, @rec_nova_003);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (1, @rec_nova_003);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_003, 2), (@rec_nova_003, 3), (@rec_nova_003, 4);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_01, @rec_nova_003);

-- CATEGORIA 2: Frango assado com batatas e alecrim
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Frango assado com batatas e alecrim', 'Frango assado com batatas douradas, alho e alecrim para uma refeição completa.', '01:10:00', 'https://www.receitasnestle.com.br/sites/default/files/srh_recipes/6db2ec8381fee7985943429cad6b995f.png', NULL, 2, 2, 4, @usr_ep_04);
SET @rec_nova_004 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Frango', '1', @rec_nova_004, 2),
('Batata', '500', @rec_nova_004, 1),
('Alho', '4', @rec_nova_004, 5),
('Azeite', '20', @rec_nova_004, 3),
('Alecrim', '5', @rec_nova_004, 1),
('Limão', '1', @rec_nova_004, 5),
('Sal', '4', @rec_nova_004, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Tempere o frango com limão, alho, sal e alecrim.', 1, @rec_nova_004),
('Distribua as batatas cortadas em uma assadeira, regue com azeite e acomode o frango por cima.', 2, @rec_nova_004),
('Asse a 200°C até o frango ficar completamente cozido e as batatas dourarem, virando-as na metade do tempo.', 3, @rec_nova_004);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_nova_004);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_004, 1), (@rec_nova_004, 7), (@rec_nova_004, 20);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_24, @rec_nova_004);

-- CATEGORIA 2: Picadinho de carne com cenoura
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Picadinho de carne com cenoura', 'Cubos de carne cozidos com cenoura e molho caseiro, em preparo simples de panela.', '00:50:00', 'https://images.unsplash.com/photo-1607623814075-e51df1bdc82f?auto=format&fit=crop&w=1200', NULL, 2, 2, 4, @usr_ep_05);
SET @rec_nova_005 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Carne bovina', '500', @rec_nova_005, 1),
('Cenoura', '2', @rec_nova_005, 5),
('Cebola', '1', @rec_nova_005, 5),
('Alho', '2', @rec_nova_005, 5),
('Tomate', '2', @rec_nova_005, 5),
('Água', '300', @rec_nova_005, 3),
('Sal', '4', @rec_nova_005, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte a carne em cubos e pique a cebola, o alho e o tomate.', 1, @rec_nova_005),
('Doure a carne em uma panela, acrescente os temperos, o tomate e a água; cozinhe até começar a amaciar.', 2, @rec_nova_005),
('Junte a cenoura em rodelas e cozinhe até que a carne e os legumes estejam macios.', 3, @rec_nova_005);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_nova_005);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_005, 1), (@rec_nova_005, 7), (@rec_nova_005, 20);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_24, @rec_nova_005);

-- CATEGORIA 2: Bife acebolado com arroz
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Bife acebolado com arroz', 'Bifes dourados acompanhados de cebolas macias e arroz branco soltinho.', '00:35:00', 'https://images.unsplash.com/photo-1558030006-450675393462?auto=format&fit=crop&w=1200', NULL, 2, 1, 2, @usr_ep_06);
SET @rec_nova_006 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Carne bovina', '300', @rec_nova_006, 1),
('Cebola', '2', @rec_nova_006, 5),
('Arroz', '160', @rec_nova_006, 1),
('Alho', '2', @rec_nova_006, 5),
('Óleo', '15', @rec_nova_006, 3),
('Sal', '4', @rec_nova_006, 1),
('Água', '320', @rec_nova_006, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare o arroz: refogue o alho em parte do óleo, acrescente o arroz e água e cozinhe até ficar macio.', 1, @rec_nova_006),
('Tempere os bifes e doure-os em uma frigideira aquecida.', 2, @rec_nova_006),
('Na mesma frigideira, refogue a cebola em rodelas e sirva sobre os bifes com o arroz.', 3, @rec_nova_006);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (2, @rec_nova_006);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_006, 1), (@rec_nova_006, 7), (@rec_nova_006, 20);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_24, @rec_nova_006);

-- CATEGORIA 3: Penne ao molho de tomate e manjericão
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Penne ao molho de tomate e manjericão', 'Penne envolvido em molho de tomate caseiro e finalizado com manjericão fresco.', '00:30:00', 'https://uploads.leouve.com.br/2025/11/ChatGPT-Image-3-de-nov.-de-2025-12_11_34.png', NULL, 1, 1, 4, @usr_ep_07);
SET @rec_nova_007 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Penne', '300', @rec_nova_007, 1),
('Tomate', '4', @rec_nova_007, 5),
('Alho', '2', @rec_nova_007, 5),
('Azeite', '15', @rec_nova_007, 3),
('Manjericão', '10', @rec_nova_007, 1),
('Parmesão', '30', @rec_nova_007, 1),
('Sal', '3', @rec_nova_007, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe o penne em água fervente com sal até ficar al dente.', 1, @rec_nova_007),
('Refogue o alho no azeite, junte os tomates picados e cozinhe até formar um molho encorpado.', 2, @rec_nova_007),
('Misture a massa ao molho, finalize com manjericão e parmesão e sirva.', 3, @rec_nova_007);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_nova_007);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_007, 6), (@rec_nova_007, 10), (@rec_nova_007, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_03, @rec_nova_007);

-- CATEGORIA 3: Nhoque ao pesto de manjericão
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Nhoque ao pesto de manjericão', 'Nhoque macio servido com pesto de manjericão, azeite e queijo ralado.', '00:40:00', 'https://snapcalorie-webflow-website.s3.us-east-2.amazonaws.com/media/food_pics_v2/medium/gnocchi_with_pesto.jpg', NULL, 2, 2, 4, @usr_ep_08);
SET @rec_nova_008 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Nhoque', '500', @rec_nova_008, 1),
('Manjericão', '30', @rec_nova_008, 1),
('Azeite', '40', @rec_nova_008, 3),
('Parmesão', '40', @rec_nova_008, 1),
('Alho', '1', @rec_nova_008, 5),
('Castanha-de-caju', '20', @rec_nova_008, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata o manjericão, o azeite, o alho, a castanha e o parmesão até formar um pesto.', 1, @rec_nova_008),
('Cozinhe o nhoque em água fervente até que os pedaços subam à superfície.', 2, @rec_nova_008),
('Escorra, reserve um pouco da água do cozimento e misture o nhoque ao pesto, ajustando a cremosidade.', 3, @rec_nova_008);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_nova_008);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_008, 6), (@rec_nova_008, 10), (@rec_nova_008, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_03, @rec_nova_008);

-- CATEGORIA 3: Yakisoba de legumes ao shoyu
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Yakisoba de legumes ao shoyu', 'Macarrão salteado com legumes variados em molho levemente encorpado.', '00:35:00', 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?auto=format&fit=crop&w=1200', NULL, 2, 1, 4, @usr_ep_09);
SET @rec_nova_009 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Macarrão para yakisoba', '300', @rec_nova_009, 1),
('Cenoura', '1', @rec_nova_009, 5),
('Brócolis', '150', @rec_nova_009, 1),
('Repolho', '150', @rec_nova_009, 1),
('Molho shoyu', '30', @rec_nova_009, 3),
('Óleo', '10', @rec_nova_009, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe o macarrão conforme as instruções da embalagem e escorra.', 1, @rec_nova_009),
('Corte os legumes em tiras e salteie em uma panela grande com um pouco de óleo.', 2, @rec_nova_009),
('Acrescente o macarrão e o shoyu, misture por alguns minutos e sirva quente.', 3, @rec_nova_009);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (3, @rec_nova_009);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_009, 6), (@rec_nova_009, 10), (@rec_nova_009, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_03, @rec_nova_009);

-- CATEGORIA 4: Brownie de chocolate intenso
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Brownie de chocolate intenso', 'Brownie de interior úmido e superfície delicadamente crocante, com sabor marcante de chocolate.', '00:40:00', 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?auto=format&fit=crop&w=1200', NULL, 2, 1, 8, @usr_ep_10);
SET @rec_nova_010 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Chocolate meio amargo', '180', @rec_nova_010, 1),
('Manteiga', '100', @rec_nova_010, 1),
('Açúcar', '150', @rec_nova_010, 1),
('Ovo', '2', @rec_nova_010, 5),
('Farinha de trigo', '80', @rec_nova_010, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Derreta o chocolate com a manteiga e misture até ficar liso.', 1, @rec_nova_010),
('Acrescente o açúcar e os ovos, depois incorpore a farinha sem bater demais.', 2, @rec_nova_010),
('Despeje em forma forrada e asse a 180°C até firmar nas bordas e manter o centro úmido.', 3, @rec_nova_010);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_nova_010);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_010, 4), (@rec_nova_010, 17), (@rec_nova_010, 19);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_04, @rec_nova_010);

-- CATEGORIA 4: Cheesecake de frutas vermelhas
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Cheesecake de frutas vermelhas', 'Cheesecake assado com base de biscoito e cobertura de frutas vermelhas.', '01:20:00', 'https://images.unsplash.com/photo-1563729784474-d77dbb933a9e?auto=format&fit=crop&w=1200', NULL, 3, 2, 8, @usr_ep_11);
SET @rec_nova_011 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Biscoito maisena', '180', @rec_nova_011, 1),
('Manteiga', '80', @rec_nova_011, 1),
('Cream cheese', '400', @rec_nova_011, 1),
('Ovo', '2', @rec_nova_011, 5),
('Açúcar', '100', @rec_nova_011, 1),
('Frutas vermelhas', '150', @rec_nova_011, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Triture os biscoitos e misture com a manteiga derretida; pressione no fundo de uma forma.', 1, @rec_nova_011),
('Bata o cream cheese com o açúcar e os ovos, espalhe sobre a base e asse em forno baixo até firmar.', 2, @rec_nova_011),
('Deixe esfriar, leve à geladeira e finalize com as frutas vermelhas.', 3, @rec_nova_011);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_nova_011);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_011, 4), (@rec_nova_011, 17), (@rec_nova_011, 19);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_04, @rec_nova_011);

-- CATEGORIA 4: Pavê de limão
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Pavê de limão', 'Sobremesa gelada em camadas de biscoito e creme de limão, finalizada com raspas cítricas.', '00:25:00', 'https://images.unsplash.com/photo-1495147466023-ac5c588e2e94?auto=format&fit=crop&w=1200', NULL, 2, 1, 8, @usr_ep_12);
SET @rec_nova_012 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Leite condensado', '395', @rec_nova_012, 1),
('Creme de leite', '200', @rec_nova_012, 1),
('Limão', '3', @rec_nova_012, 5),
('Biscoito maisena', '200', @rec_nova_012, 1),
('Leite', '100', @rec_nova_012, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture o leite condensado com o creme de leite e o suco dos limões até engrossar.', 1, @rec_nova_012),
('Passe rapidamente os biscoitos no leite e faça camadas alternadas com o creme em um refratário.', 2, @rec_nova_012),
('Finalize com raspas de limão e leve à geladeira por pelo menos 3 horas.', 3, @rec_nova_012);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_nova_012);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_012, 4), (@rec_nova_012, 2), (@rec_nova_012, 19);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_04, @rec_nova_012);

-- CATEGORIA 5: Sanduíche natural de frango
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Sanduíche natural de frango', 'Sanduíche fresco de frango desfiado, alface e tomate em pão macio.', '00:20:00', 'https://receitadaboa.com.br/wp-content/uploads/2024/08/iStock-486583786.jpg', NULL, 1, 1, 2, @usr_ep_13);
SET @rec_nova_013 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Pão de forma', '4', @rec_nova_013, 9),
('Peito de frango', '180', @rec_nova_013, 1),
('Iogurte natural', '40', @rec_nova_013, 1),
('Alface', '2', @rec_nova_013, 5),
('Tomate', '1', @rec_nova_013, 5),
('Cenoura', '40', @rec_nova_013, 1),
('Sal', '2', @rec_nova_013, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe o frango em água com sal e desfie depois de esfriar.', 1, @rec_nova_013),
('Misture o frango com iogurte e cenoura ralada.', 2, @rec_nova_013),
('Espalhe o recheio sobre o pão, acrescente alface e tomate, feche e corte ao meio.', 3, @rec_nova_013);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_nova_013);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_013, 5), (@rec_nova_013, 8), (@rec_nova_013, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_12, @rec_nova_013);

-- CATEGORIA 5: Crepe salgado de queijo e tomate
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Crepe salgado de queijo e tomate', 'Massa fina de crepe recheada com queijo derretido e tomate temperado.', '00:25:00', 'https://images.unsplash.com/photo-1555126634-323283e090fa?auto=format&fit=crop&w=1200', NULL, 1, 1, 2, @usr_ep_14);
SET @rec_nova_014 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '100', @rec_nova_014, 1),
('Leite', '180', @rec_nova_014, 3),
('Ovo', '1', @rec_nova_014, 5),
('Queijo muçarela', '80', @rec_nova_014, 1),
('Tomate', '1', @rec_nova_014, 5),
('Orégano', '2', @rec_nova_014, 8);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata a farinha, o leite e o ovo até obter uma massa lisa.', 1, @rec_nova_014),
('Despeje uma camada fina em frigideira antiaderente e doure dos dois lados.', 2, @rec_nova_014),
('Recheie com queijo, tomate e orégano, dobre e aqueça até o queijo derreter.', 3, @rec_nova_014);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_nova_014);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_014, 5), (@rec_nova_014, 3), (@rec_nova_014, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_12, @rec_nova_014);

-- CATEGORIA 5: Hambúrguer de grão-de-bico
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Hambúrguer de grão-de-bico', 'Hambúrguer vegetariano de grão-de-bico temperado, servido em pão com folhas frescas.', '00:35:00', 'https://images.unsplash.com/photo-1551782450-a2132b4ba21d?auto=format&fit=crop&w=1200', NULL, 1, 1, 2, @usr_ep_15);
SET @rec_nova_015 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Grão-de-bico', '250', @rec_nova_015, 1),
('Aveia', '40', @rec_nova_015, 1),
('Cebola', '1', @rec_nova_015, 5),
('Alho', '1', @rec_nova_015, 5),
('Pão de hambúrguer', '2', @rec_nova_015, 5),
('Alface', '2', @rec_nova_015, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Amasse o grão-de-bico cozido e misture com aveia, cebola e alho picados.', 1, @rec_nova_015),
('Modele dois hambúrgueres e doure em frigideira antiaderente dos dois lados.', 2, @rec_nova_015),
('Sirva nos pães com alface e tomate.', 3, @rec_nova_015);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (5, @rec_nova_015);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_015, 5), (@rec_nova_015, 10), (@rec_nova_015, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_12, @rec_nova_015);

-- CATEGORIA 6: Sopa cremosa de abóbora
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Sopa cremosa de abóbora', 'Sopa aveludada de abóbora com cebola, alho e um toque de gengibre.', '00:35:00', 'https://images.unsplash.com/photo-1603105037880-880cd4edfb0d?auto=format&fit=crop&w=1200', NULL, 1, 1, 4, @usr_ep_16);
SET @rec_nova_016 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Abóbora', '600', @rec_nova_016, 1),
('Cebola', '1', @rec_nova_016, 5),
('Alho', '2', @rec_nova_016, 5),
('Gengibre', '5', @rec_nova_016, 1),
('Água', '700', @rec_nova_016, 3),
('Azeite', '15', @rec_nova_016, 3),
('Sal', '3', @rec_nova_016, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue a cebola e o alho no azeite e acrescente a abóbora em cubos.', 1, @rec_nova_016),
('Adicione a água e o gengibre e cozinhe até a abóbora ficar bem macia.', 2, @rec_nova_016),
('Bata até obter um creme liso, volte à panela, ajuste o sal e aqueça antes de servir.', 3, @rec_nova_016);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_nova_016);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_016, 10), (@rec_nova_016, 11), (@rec_nova_016, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_09, @rec_nova_016);

-- CATEGORIA 6: Caldo de mandioquinha
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Caldo de mandioquinha', 'Caldo cremoso de mandioquinha com alho-poró e cheiro-verde.', '00:40:00', 'https://images.unsplash.com/photo-1579684947550-22e945225d9a?auto=format&fit=crop&w=1200', NULL, 1, 1, 4, @usr_ep_17);
SET @rec_nova_017 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Mandioquinha', '500', @rec_nova_017, 1),
('Alho-poró', '80', @rec_nova_017, 1),
('Cebola', '1', @rec_nova_017, 5),
('Água', '700', @rec_nova_017, 3),
('Azeite', '15', @rec_nova_017, 3),
('Salsinha', '10', @rec_nova_017, 1),
('Sal', '3', @rec_nova_017, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Descasque a mandioquinha e corte em pedaços; fatie o alho-poró.', 1, @rec_nova_017),
('Refogue a cebola e o alho-poró no azeite, acrescente a mandioquinha e cubra com água.', 2, @rec_nova_017),
('Cozinhe até amaciar, bata até ficar cremoso e finalize com salsinha.', 3, @rec_nova_017);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_nova_017);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_017, 10), (@rec_nova_017, 11), (@rec_nova_017, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_09, @rec_nova_017);

-- CATEGORIA 6: Sopa de lentilha com legumes
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Sopa de lentilha com legumes', 'Lentilhas cozidas com cenoura, tomate e temperos em um caldo reconfortante.', '00:45:00', 'https://images.unsplash.com/photo-1594756202469-9ff9799b2e4e?auto=format&fit=crop&w=1200', NULL, 1, 1, 4, @usr_ep_18);
SET @rec_nova_018 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Lentilha', '180', @rec_nova_018, 1),
('Cenoura', '1', @rec_nova_018, 5),
('Tomate', '2', @rec_nova_018, 5),
('Cebola', '1', @rec_nova_018, 5),
('Água', '800', @rec_nova_018, 3),
('Azeite', '10', @rec_nova_018, 3),
('Sal', '3', @rec_nova_018, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Lave a lentilha e corte a cenoura, o tomate e a cebola.', 1, @rec_nova_018),
('Refogue a cebola no azeite, acrescente os demais ingredientes e cubra com água.', 2, @rec_nova_018),
('Cozinhe até a lentilha e a cenoura ficarem macias, ajuste o sal e sirva.', 3, @rec_nova_018);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (6, @rec_nova_018);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_018, 10), (@rec_nova_018, 11), (@rec_nova_018, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_09, @rec_nova_018);

-- CATEGORIA 7: Salada caprese
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Salada caprese', 'Salada italiana de tomate, muçarela e manjericão temperada com azeite.', '00:15:00', 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?auto=format&fit=crop&w=1200', NULL, 2, 1, 2, @usr_ep_19);
SET @rec_nova_019 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Tomate', '3', @rec_nova_019, 5),
('Muçarela de búfala', '150', @rec_nova_019, 1),
('Manjericão', '10', @rec_nova_019, 1),
('Azeite', '15', @rec_nova_019, 3),
('Sal', '2', @rec_nova_019, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Lave os tomates e corte-os em rodelas.', 1, @rec_nova_019),
('Fatie a muçarela e intercale com os tomates em um prato.', 2, @rec_nova_019),
('Distribua as folhas de manjericão, regue com azeite e tempere com sal.', 3, @rec_nova_019);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_nova_019);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_019, 10), (@rec_nova_019, 11), (@rec_nova_019, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_10, @rec_nova_019);

-- CATEGORIA 7: Salada de grão-de-bico com pepino
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Salada de grão-de-bico com pepino', 'Salada fria de grão-de-bico, pepino e tomate com molho leve de limão.', '00:20:00', 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=1200', NULL, 1, 1, 4, @usr_ep_21);
SET @rec_nova_021 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Grão-de-bico', '250', @rec_nova_021, 1),
('Pepino', '1', @rec_nova_021, 5),
('Tomate-cereja', '120', @rec_nova_021, 1),
('Cebola roxa', '40', @rec_nova_021, 1),
('Limão', '1', @rec_nova_021, 5),
('Azeite', '15', @rec_nova_021, 3),
('Sal', '2', @rec_nova_021, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe o grão-de-bico até ficar macio e escorra bem.', 1, @rec_nova_021),
('Corte o pepino, os tomates e a cebola em pedaços pequenos.', 2, @rec_nova_021),
('Misture os ingredientes e tempere com limão, azeite e sal.', 3, @rec_nova_021);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (7, @rec_nova_021);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_021, 10), (@rec_nova_021, 11), (@rec_nova_021, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_10, @rec_nova_021);

-- CATEGORIA 8: Limonada suíça
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Limonada suíça', 'Bebida cítrica feita com limão e água gelada, batida rapidamente no liquidificador.', '00:10:00', 'https://images.unsplash.com/photo-1551024709-8f23befc6f87?auto=format&fit=crop&w=1200', NULL, 1, 1, 2, @usr_ep_22);
SET @rec_nova_022 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Limão', '2', @rec_nova_022, 5),
('Água gelada', '500', @rec_nova_022, 3),
('Açúcar', '30', @rec_nova_022, 1),
('Gelo', '1', @rec_nova_022, 6);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Lave os limões, corte em quatro partes e retire as sementes.', 1, @rec_nova_022),
('Bata rapidamente os limões com a água e o açúcar.', 2, @rec_nova_022),
('Coe, sirva com gelo e consuma logo após o preparo.', 3, @rec_nova_022);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (8, @rec_nova_022);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_022, 2), (@rec_nova_022, 3), (@rec_nova_022, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_27, @rec_nova_022);

-- CATEGORIA 8: Vitamina de manga com leite
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Vitamina de manga com leite', 'Vitamina cremosa de manga batida com leite gelado e um toque de mel.', '00:10:00', 'https://images.unsplash.com/photo-1622597467836-f3285f2131b8?auto=format&fit=crop&w=1200', NULL, 1, 1, 2, @usr_ep_23);
SET @rec_nova_023 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Manga', '1', @rec_nova_023, 5),
('Leite', '250', @rec_nova_023, 3),
('Mel', '10', @rec_nova_023, 1),
('Gelo', '3', @rec_nova_023, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Descasque a manga e corte a polpa em cubos.', 1, @rec_nova_023),
('Coloque a manga, o leite e o mel no liquidificador.', 2, @rec_nova_023),
('Bata até ficar homogêneo e sirva gelado.', 3, @rec_nova_023);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (8, @rec_nova_023);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_023, 2), (@rec_nova_023, 3), (@rec_nova_023, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_27, @rec_nova_023);

-- CATEGORIA 8: Chá gelado de pêssego
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Chá gelado de pêssego', 'Chá preto gelado aromatizado com pêssego e limão, servido com gelo.', '00:20:00', 'https://images.unsplash.com/photo-1497534446932-c925b458314e?auto=format&fit=crop&w=1200', NULL, 1, 1, 4, @usr_ep_24);
SET @rec_nova_024 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Chá preto', '2', @rec_nova_024, 8),
('Água', '500', @rec_nova_024, 3),
('Pêssego', '2', @rec_nova_024, 5),
('Limão', '1', @rec_nova_024, 5),
('Açúcar', '20', @rec_nova_024, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Prepare o chá preto com a água quente e deixe em infusão pelo tempo indicado.', 1, @rec_nova_024),
('Retire os sachês, adoce enquanto ainda estiver morno e deixe esfriar.', 2, @rec_nova_024),
('Acrescente o pêssego fatiado e o limão e sirva com gelo.', 3, @rec_nova_024);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (8, @rec_nova_024);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_024, 2), (@rec_nova_024, 3), (@rec_nova_024, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_27, @rec_nova_024);

-- CATEGORIA 9: Bolo de laranja com calda
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Bolo de laranja com calda', 'Bolo fofinho de laranja finalizado com uma calda cítrica simples.', '00:50:00', 'https://images.unsplash.com/photo-1565958011703-44f9829ba187?auto=format&fit=crop&w=1200', NULL, 1, 1, 8, @usr_ep_25);
SET @rec_nova_025 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '220', @rec_nova_025, 1),
('Laranja', '2', @rec_nova_025, 5),
('Ovo', '3', @rec_nova_025, 5),
('Açúcar', '160', @rec_nova_025, 1),
('Óleo', '80', @rec_nova_025, 3),
('Fermento químico', '10', @rec_nova_025, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata os ovos, o açúcar, o óleo e o suco de laranja até misturar.', 1, @rec_nova_025),
('Acrescente a farinha e o fermento e mexa até formar uma massa uniforme.', 2, @rec_nova_025),
('Asse a 180°C até dourar e finalize com uma calda feita de suco de laranja e açúcar.', 3, @rec_nova_025);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (9, @rec_nova_025);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_025, 3), (@rec_nova_025, 4), (@rec_nova_025, 17);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_23, @rec_nova_025);

-- CATEGORIA 9: Torta de banana com canela
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Torta de banana com canela', 'Torta caseira com camadas de banana e farofa doce aromatizada com canela.', '00:55:00', 'https://images.unsplash.com/photo-1558961363-fa8fdf82db35?auto=format&fit=crop&w=1200', NULL, 1, 1, 8, @usr_ep_26);
SET @rec_nova_026 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Banana', '5', @rec_nova_026, 5),
('Farinha de trigo', '180', @rec_nova_026, 1),
('Açúcar', '100', @rec_nova_026, 1),
('Manteiga', '80', @rec_nova_026, 1),
('Ovo', '1', @rec_nova_026, 5),
('Canela em pó', '4', @rec_nova_026, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Fatie as bananas e distribua em uma forma untada.', 1, @rec_nova_026),
('Misture a farinha, o açúcar, a manteiga e a canela até formar uma farofa; espalhe sobre as bananas e adicione o ovo batido.', 2, @rec_nova_026),
('Asse a 180°C até a superfície dourar e a massa firmar.', 3, @rec_nova_026);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (9, @rec_nova_026);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_026, 3), (@rec_nova_026, 4), (@rec_nova_026, 17);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_28, @rec_nova_026);

-- CATEGORIA 9: Bolo de fubá cremoso
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Bolo de fubá cremoso', 'Bolo de fubá macio com textura cremosa no centro e aroma de erva-doce.', '00:50:00', 'https://images.unsplash.com/photo-1542826438-bd32f43d626f?auto=format&fit=crop&w=1200', NULL, 1, 1, 8, @usr_ep_27);
SET @rec_nova_027 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Fubá', '160', @rec_nova_027, 1),
('Farinha de trigo', '60', @rec_nova_027, 1),
('Leite', '500', @rec_nova_027, 3),
('Ovo', '3', @rec_nova_027, 5),
('Açúcar', '180', @rec_nova_027, 1),
('Fermento químico', '10', @rec_nova_027, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata o leite, os ovos e o açúcar até ficar homogêneo.', 1, @rec_nova_027),
('Acrescente o fubá, a farinha e o fermento e misture bem.', 2, @rec_nova_027),
('Despeje em forma untada e asse a 180°C até dourar e firmar nas bordas.', 3, @rec_nova_027);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (9, @rec_nova_027);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_027, 3), (@rec_nova_027, 4), (@rec_nova_027, 17);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_23, @rec_nova_027);

-- CATEGORIA 10: Quiche de alho-poró e parmesão
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Quiche de alho-poró e parmesão', 'Quiche assada com recheio cremoso de alho-poró e queijo.', '01:00:00', 'https://images.unsplash.com/photo-1539252554453-80ab65ce3586?auto=format&fit=crop&w=1200', NULL, 2, 2, 6, @usr_ep_28);
SET @rec_nova_028 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '200', @rec_nova_028, 1),
('Manteiga', '90', @rec_nova_028, 1),
('Ovo', '3', @rec_nova_028, 5),
('Alho-poró', '120', @rec_nova_028, 1),
('Creme de leite', '200', @rec_nova_028, 1),
('Queijo parmesão', '40', @rec_nova_028, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture a farinha com a manteiga e uma pitada de sal até formar uma massa; pressione na forma.', 1, @rec_nova_028),
('Refogue o alho-poró, misture com os ovos, o creme de leite e o queijo e despeje sobre a massa.', 2, @rec_nova_028),
('Asse a 180°C até o recheio firmar e a superfície dourar.', 3, @rec_nova_028);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (10, @rec_nova_028);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_028, 5), (@rec_nova_028, 8), (@rec_nova_028, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_28, @rec_nova_028);

-- CATEGORIA 10: Escondidinho cremoso de frango com requeijão
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Escondidinho cremoso de frango com requeijão', 'Frango desfiado temperado coberto por purê de mandioca e gratinado.', '01:00:00', 'https://images.unsplash.com/photo-1559847844-5315695dadae?auto=format&fit=crop&w=1200', NULL, 2, 2, 6, @usr_ep_29);
SET @rec_nova_029 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Peito de frango', '350', @rec_nova_029, 1),
('Mandioca', '600', @rec_nova_029, 1),
('Requeijão', '100', @rec_nova_029, 1),
('Cebola', '1', @rec_nova_029, 5),
('Tomate', '1', @rec_nova_029, 5),
('Queijo muçarela', '80', @rec_nova_029, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe o frango, desfie e refogue com cebola e tomate.', 1, @rec_nova_029),
('Cozinhe a mandioca, amasse e misture com o requeijão até formar um purê.', 2, @rec_nova_029),
('Monte o frango em um refratário, cubra com o purê e a muçarela e leve ao forno para gratinar.', 3, @rec_nova_029);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (10, @rec_nova_029);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_029, 5), (@rec_nova_029, 8), (@rec_nova_029, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_28, @rec_nova_029);

-- CATEGORIA 11: Molho de tomate caseiro
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Molho de tomate caseiro', 'Molho de tomate cozido lentamente com alho, cebola e manjericão.', '00:35:00', 'https://images.unsplash.com/photo-1534939561126-855b8675edd7?auto=format&fit=crop&w=1200', NULL, 1, 1, 4, @usr_ep_31);
SET @rec_nova_031 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Tomate', '700', @rec_nova_031, 1),
('Cebola', '1', @rec_nova_031, 5),
('Alho', '3', @rec_nova_031, 5),
('Azeite', '20', @rec_nova_031, 3),
('Manjericão', '10', @rec_nova_031, 1),
('Sal', '4', @rec_nova_031, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique os tomates, a cebola e o alho.', 1, @rec_nova_031),
('Refogue a cebola e o alho no azeite, acrescente o tomate e cozinhe em fogo baixo até desmanchar.', 2, @rec_nova_031),
('Ajuste o sal, finalize com manjericão e use ou armazene refrigerado após esfriar.', 3, @rec_nova_031);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (11, @rec_nova_031);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_031, 3), (@rec_nova_031, 10), (@rec_nova_031, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_19, @rec_nova_031);

-- CATEGORIA 11: Chimichurri de ervas
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Chimichurri de ervas', 'Molho de ervas com salsa, orégano, alho, vinagre e azeite para acompanhar grelhados.', '00:10:00', 'https://images.unsplash.com/photo-1596040033229-a9821ebd058d?auto=format&fit=crop&w=1200', NULL, 1, 1, 4, @usr_ep_32);
SET @rec_nova_032 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Salsinha', '30', @rec_nova_032, 1),
('Orégano', '5', @rec_nova_032, 1),
('Alho', '2', @rec_nova_032, 5),
('Vinagre', '30', @rec_nova_032, 3),
('Azeite', '60', @rec_nova_032, 3),
('Pimenta-do-reino', '2', @rec_nova_032, 8);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Pique finamente a salsinha e o alho.', 1, @rec_nova_032),
('Misture com orégano, vinagre, azeite, pimenta e sal.', 2, @rec_nova_032),
('Deixe descansar por alguns minutos para integrar os sabores antes de servir.', 3, @rec_nova_032);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (11, @rec_nova_032);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_032, 3), (@rec_nova_032, 10), (@rec_nova_032, 24);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_19, @rec_nova_032);

-- CATEGORIA 12: Broa de milho caseira
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Broa de milho caseira', 'Broa de milho levemente adocicada, com interior macio e casquinha dourada.', '00:45:00', 'https://images.unsplash.com/photo-1586444248902-2f64eddc13df?auto=format&fit=crop&w=1200', NULL, 1, 1, 8, @usr_ep_35);
SET @rec_nova_035 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Fubá', '180', @rec_nova_035, 1),
('Farinha de trigo', '100', @rec_nova_035, 1),
('Açúcar', '60', @rec_nova_035, 1),
('Leite', '150', @rec_nova_035, 3),
('Ovo', '1', @rec_nova_035, 5),
('Fermento químico', '8', @rec_nova_035, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture o fubá, a farinha, o açúcar e o fermento.', 1, @rec_nova_035),
('Acrescente o leite e o ovo e misture até formar uma massa moldável.', 2, @rec_nova_035),
('Modele broas, disponha em assadeira e asse a 180°C até dourar.', 3, @rec_nova_035);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (12, @rec_nova_035);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_035, 1), (@rec_nova_035, 3), (@rec_nova_035, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_07, @rec_nova_035);

-- CATEGORIA 12: Pão de batata macio
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Pão de batata macio', 'Pãezinhos macios de batata, ideais para servir no café da manhã ou no lanche.', '01:30:00', 'https://images.unsplash.com/photo-1530610476181-d83430b64dcd?auto=format&fit=crop&w=1200', NULL, 2, 2, 8, @usr_ep_36);
SET @rec_nova_036 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Batata', '250', @rec_nova_036, 1),
('Farinha de trigo', '400', @rec_nova_036, 1),
('Leite', '100', @rec_nova_036, 3),
('Ovo', '1', @rec_nova_036, 5),
('Fermento biológico seco', '8', @rec_nova_036, 1),
('Manteiga', '30', @rec_nova_036, 1),
('Sal', '5', @rec_nova_036, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe a batata, amasse e deixe amornar.', 1, @rec_nova_036),
('Misture a batata com leite, ovo, manteiga e fermento; incorpore a farinha aos poucos e sove.', 2, @rec_nova_036),
('Deixe crescer, modele os pães e asse a 180°C até dourar.', 3, @rec_nova_036);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (12, @rec_nova_036);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_036, 1), (@rec_nova_036, 3), (@rec_nova_036, 16);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_07, @rec_nova_036);

-- CATEGORIA 13: Bowl proteico de frango
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Bowl proteico de frango', 'Bowl de frango grelhado com arroz e legumes, preparado em porção individual.', '00:30:00', 'https://images.unsplash.com/photo-1511690743698-d9d85f2fbf38?auto=format&fit=crop&w=1200', NULL, 2, 1, 2, @usr_ep_37);
SET @rec_nova_037 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Peito de frango', '150', @rec_nova_037, 1),
('Arroz integral', '100', @rec_nova_037, 1),
('Brócolis', '80', @rec_nova_037, 1),
('Cenoura', '1', @rec_nova_037, 5),
('Azeite', '10', @rec_nova_037, 3),
('Limão', '1', @rec_nova_037, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe o arroz integral e reserve.', 1, @rec_nova_037),
('Tempere o frango com limão e sal e grelhe até ficar completamente cozido; corte em tiras.', 2, @rec_nova_037),
('Monte o bowl com arroz, frango e legumes cozidos, finalizando com um fio de azeite.', 3, @rec_nova_037);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (13, @rec_nova_037);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_037, 12), (@rec_nova_037, 13), (@rec_nova_037, 15);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_22, @rec_nova_037);

-- CATEGORIA 13: Omelete proteica de espinafre
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Omelete proteica de espinafre', 'Omelete com ovos, claras, espinafre e queijo minas para uma refeição rápida.', '00:15:00', 'https://images.unsplash.com/photo-1543353071-873f17a7a088?auto=format&fit=crop&w=1200', NULL, 1, 1, 2, @usr_ep_38);
SET @rec_nova_038 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Ovo', '2', @rec_nova_038, 5),
('Espinafre', '60', @rec_nova_038, 1),
('Queijo minas', '40', @rec_nova_038, 1),
('Leite', '15', @rec_nova_038, 3),
('Azeite', '5', @rec_nova_038, 3),
('Sal', '2', @rec_nova_038, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Bata os ovos com o leite e misture o espinafre picado.', 1, @rec_nova_038),
('Aqueça o azeite em frigideira antiaderente e despeje a mistura.', 2, @rec_nova_038),
('Acrescente o queijo, cozinhe em fogo baixo até firmar e dobre a omelete.', 3, @rec_nova_038);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (13, @rec_nova_038);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_038, 12), (@rec_nova_038, 13), (@rec_nova_038, 15);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_22, @rec_nova_038);

-- CATEGORIA 13: Iogurte proteico com frutas
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Iogurte proteico com frutas', 'Iogurte natural enriquecido com leite em pó e servido com frutas frescas.', '00:10:00', 'https://images.unsplash.com/photo-1488477181946-6428a0291777?auto=format&fit=crop&w=1200', NULL, 1, 1, 2, @usr_ep_39);
SET @rec_nova_039 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Iogurte natural', '170', @rec_nova_039, 1),
('Leite em pó', '25', @rec_nova_039, 1),
('Morango', '4', @rec_nova_039, 5),
('Banana', '1', @rec_nova_039, 5),
('Aveia', '15', @rec_nova_039, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture o iogurte com o leite em pó até ficar cremoso.', 1, @rec_nova_039),
('Lave e corte os morangos e fatie a banana.', 2, @rec_nova_039),
('Sirva o iogurte com as frutas e finalize com aveia.', 3, @rec_nova_039);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (13, @rec_nova_039);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_039, 12), (@rec_nova_039, 13), (@rec_nova_039, 15);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_22, @rec_nova_039);

-- CATEGORIA 14: Berinjela recheada com ricota
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Berinjela recheada com ricota', 'Metades de berinjela assadas e recheadas com ricota, tomate e ervas.', '00:45:00', 'https://images.unsplash.com/photo-1529042410759-befb1204b468?auto=format&fit=crop&w=1200', NULL, 2, 1, 4, @usr_ep_40);
SET @rec_nova_040 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Berinjela', '2', @rec_nova_040, 5),
('Ricota', '150', @rec_nova_040, 1),
('Tomate', '2', @rec_nova_040, 5),
('Cebola', '1', @rec_nova_040, 5),
('Azeite', '15', @rec_nova_040, 3),
('Salsinha', '10', @rec_nova_040, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte as berinjelas ao meio no sentido do comprimento e retire parte da polpa.', 1, @rec_nova_040),
('Refogue a polpa com cebola e tomate, desligue e misture a ricota e a salsinha.', 2, @rec_nova_040),
('Recheie as berinjelas e asse a 190°C até ficarem macias.', 3, @rec_nova_040);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (14, @rec_nova_040);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_040, 10), (@rec_nova_040, 11), (@rec_nova_040, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_17, @rec_nova_040);

-- CATEGORIA 14: Risoto vegetariano de abóbora
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Risoto vegetariano de abóbora', 'Risoto cremoso de abóbora com arroz arbóreo, caldo de legumes e parmesão.', '00:45:00', 'https://images.unsplash.com/photo-1504754524776-8f4f37790ca0?auto=format&fit=crop&w=1200', NULL, 2, 2, 4, @usr_ep_41);
SET @rec_nova_041 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Arroz arbóreo', '250', @rec_nova_041, 1),
('Abóbora', '250', @rec_nova_041, 1),
('Caldo de legumes', '800', @rec_nova_041, 3),
('Cebola', '1', @rec_nova_041, 5),
('Parmesão', '50', @rec_nova_041, 1),
('Manteiga', '30', @rec_nova_041, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe a abóbora em cubos até ficar macia e reserve.', 1, @rec_nova_041),
('Refogue a cebola na manteiga, acrescente o arroz e adicione o caldo quente aos poucos, mexendo.', 2, @rec_nova_041),
('Quando o arroz estiver al dente, misture a abóbora e o parmesão e sirva cremoso.', 3, @rec_nova_041);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (14, @rec_nova_041);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_041, 10), (@rec_nova_041, 11), (@rec_nova_041, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_17, @rec_nova_041);

-- CATEGORIA 14: Abobrinha gratinada
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Abobrinha gratinada', 'Fatias de abobrinha cobertas com molho leve e queijo gratinado no forno.', '00:35:00', 'https://images.unsplash.com/photo-1543339308-43e59d6b73a6?auto=format&fit=crop&w=1200', NULL, 1, 1, 4, @usr_ep_42);
SET @rec_nova_042 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Abobrinha', '2', @rec_nova_042, 5),
('Creme de leite', '100', @rec_nova_042, 1),
('Queijo muçarela', '80', @rec_nova_042, 1),
('Alho', '1', @rec_nova_042, 5),
('Azeite', '10', @rec_nova_042, 3),
('Orégano', '2', @rec_nova_042, 8),
('Sal', '2', @rec_nova_042, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Corte as abobrinhas em rodelas e disponha em um refratário untado.', 1, @rec_nova_042),
('Misture o creme de leite com alho e sal e espalhe sobre as abobrinhas.', 2, @rec_nova_042),
('Cubra com muçarela e orégano e leve ao forno a 200°C até gratinar.', 3, @rec_nova_042);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (14, @rec_nova_042);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_042, 10), (@rec_nova_042, 11), (@rec_nova_042, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_17, @rec_nova_042);

-- CATEGORIA 15: Tofu grelhado com legumes
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Tofu grelhado com legumes', 'Tofu dourado acompanhado de legumes salteados e molho de shoyu.', '00:30:00', 'https://images.unsplash.com/photo-1512058564366-18510be2db19?auto=format&fit=crop&w=1200', NULL, 2, 1, 4, @usr_ep_43);
SET @rec_nova_043 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Tofu', '250', @rec_nova_043, 1),
('Brócolis', '100', @rec_nova_043, 1),
('Cenoura', '1', @rec_nova_043, 5),
('Molho shoyu', '25', @rec_nova_043, 3),
('Azeite', '10', @rec_nova_043, 3),
('Gengibre', '5', @rec_nova_043, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Seque o tofu e corte em cubos; corte os legumes em pedaços pequenos.', 1, @rec_nova_043),
('Doure o tofu em uma frigideira com azeite e reserve.', 2, @rec_nova_043),
('Salteie os legumes, acrescente o shoyu e o gengibre, volte o tofu à panela e misture.', 3, @rec_nova_043);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (15, @rec_nova_043);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_043, 10), (@rec_nova_043, 11), (@rec_nova_043, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_14, @rec_nova_043);

-- CATEGORIA 15: Falafel de grão-de-bico assado com ervas
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Falafel de grão-de-bico assado com ervas', 'Bolinho assado de grão-de-bico com ervas e especiarias, sem ingredientes de origem animal.', '00:45:00', 'https://images.unsplash.com/photo-1579751626657-72bc17010498?auto=format&fit=crop&w=1200', NULL, 1, 1, 4, @usr_ep_44);
SET @rec_nova_044 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Grão-de-bico', '250', @rec_nova_044, 1),
('Cebola', '1', @rec_nova_044, 5),
('Alho', '2', @rec_nova_044, 5),
('Salsinha', '20', @rec_nova_044, 1),
('Cominho', '4', @rec_nova_044, 1),
('Azeite', '15', @rec_nova_044, 3),
('Sal', '3', @rec_nova_044, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Deixe o grão-de-bico seco de molho, escorra e processe com cebola, alho e ervas.', 1, @rec_nova_044),
('Tempere com cominho e sal, modele bolinhos e disponha em assadeira untada.', 2, @rec_nova_044),
('Regue com azeite e asse a 200°C, virando na metade do tempo, até dourar.', 3, @rec_nova_044);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (15, @rec_nova_044);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_044, 10), (@rec_nova_044, 11), (@rec_nova_044, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_14, @rec_nova_044);

-- CATEGORIA 15: Curry vegano de grão-de-bico
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Curry vegano de grão-de-bico', 'Grão-de-bico cozido em molho de tomate, leite de coco e curry.', '00:35:00', 'https://images.unsplash.com/photo-1528207776546-365bb710ee93?auto=format&fit=crop&w=1200', NULL, 2, 1, 4, @usr_ep_45);
SET @rec_nova_045 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Grão-de-bico', '300', @rec_nova_045, 1),
('Leite de coco', '200', @rec_nova_045, 3),
('Tomate', '2', @rec_nova_045, 5),
('Cebola', '1', @rec_nova_045, 5),
('Curry', '5', @rec_nova_045, 1),
('Azeite', '10', @rec_nova_045, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Refogue a cebola no azeite e acrescente o curry.', 1, @rec_nova_045),
('Junte o tomate picado, o grão-de-bico cozido e o leite de coco.', 2, @rec_nova_045),
('Cozinhe em fogo baixo até o molho encorpar e sirva com arroz.', 3, @rec_nova_045);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (15, @rec_nova_045);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_045, 10), (@rec_nova_045, 11), (@rec_nova_045, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_14, @rec_nova_045);

-- CATEGORIA 16: Dadinho de tapioca com queijo coalho
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Dadinho de tapioca com queijo coalho', 'Dadinho crocante de tapioca e queijo coalho, assado ou dourado até formar casquinha.', '01:00:00', 'https://images.unsplash.com/photo-1565299507177-b0ac66763828?auto=format&fit=crop&w=1200', NULL, 2, 1, 4, @usr_ep_46);
SET @rec_nova_046 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Tapioca granulada', '200', @rec_nova_046, 1),
('Queijo coalho', '200', @rec_nova_046, 1),
('Leite', '300', @rec_nova_046, 3),
('Sal', '3', @rec_nova_046, 1),
('Orégano', '2', @rec_nova_046, 8);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Aqueça o leite até começar a levantar vapor e tempere com sal.', 1, @rec_nova_046),
('Misture a tapioca granulada e o queijo coalho ralado até engrossar; espalhe em uma forma e refrigere até firmar.', 2, @rec_nova_046),
('Corte em cubos e asse ou doure em frigideira até ficarem crocantes.', 3, @rec_nova_046);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (16, @rec_nova_046);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_046, 5), (@rec_nova_046, 16), (@rec_nova_046, 29);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_21, @rec_nova_046);

-- CATEGORIA 16: Bolinho de bacalhau
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Bolinho de bacalhau', 'Bolinho de bacalhau com batata e salsinha, moldado em pequenas porções para servir como petisco.', '00:50:00', 'https://images.unsplash.com/photo-1510130387422-82bed34b37e9?auto=format&fit=crop&w=1200', NULL, 3, 2, 6, @usr_ep_47);
SET @rec_nova_047 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Bacalhau dessalgado', '250', @rec_nova_047, 1),
('Batata', '300', @rec_nova_047, 1),
('Ovo', '1', @rec_nova_047, 5),
('Salsinha', '15', @rec_nova_047, 1),
('Cebola', '30', @rec_nova_047, 1),
('Azeite', '10', @rec_nova_047, 3);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Cozinhe o bacalhau, desfie e retire eventuais espinhas; cozinhe e amasse as batatas.', 1, @rec_nova_047),
('Misture o bacalhau com a batata, o ovo, a cebola e a salsinha até formar uma massa firme.', 2, @rec_nova_047),
('Modele os bolinhos e asse em forno preaquecido até dourarem, virando na metade do tempo.', 3, @rec_nova_047);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (16, @rec_nova_047);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_047, 5), (@rec_nova_047, 16), (@rec_nova_047, 29);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_21, @rec_nova_047);

-- CATEGORIA 16: Chips de batata-doce
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Chips de batata-doce', 'Lâminas finas de batata-doce temperadas e assadas até ficarem crocantes.', '00:30:00', 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?auto=format&fit=crop&w=1200', NULL, 1, 1, 4, @usr_ep_48);
SET @rec_nova_048 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Batata-doce', '2', @rec_nova_048, 5),
('Azeite', '10', @rec_nova_048, 3),
('Páprica doce', '3', @rec_nova_048, 1),
('Sal', '3', @rec_nova_048, 1),
('Alecrim', '3', @rec_nova_048, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Lave e fatie a batata-doce em rodelas bem finas.', 1, @rec_nova_048),
('Misture as fatias com azeite, páprica, alecrim e sal.', 2, @rec_nova_048),
('Disponha em uma única camada e asse a 200°C, virando até dourar e ficar crocante.', 3, @rec_nova_048);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (16, @rec_nova_048);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_048, 5), (@rec_nova_048, 16), (@rec_nova_048, 29);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_21, @rec_nova_048);

-- CATEGORIA 17: Suco de melancia com limão
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Suco de melancia com limão', 'Suco leve de melancia com limão, preparado sem complicação e servido bem gelado.', '00:10:00', 'https://images.unsplash.com/photo-1546173159-315724a31696?auto=format&fit=crop&w=1200', NULL, 1, 1, 2, @usr_ep_49);
SET @rec_nova_049 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Melancia', '400', @rec_nova_049, 1),
('Limão', '1', @rec_nova_049, 5),
('Água gelada', '100', @rec_nova_049, 3),
('Gelo', '4', @rec_nova_049, 5);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Retire as sementes da melancia e corte a polpa em cubos.', 1, @rec_nova_049),
('Bata a melancia com o suco de limão e a água gelada.', 2, @rec_nova_049),
('Sirva com gelo; coe somente se desejar uma bebida mais lisa.', 3, @rec_nova_049);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (17, @rec_nova_049);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_049, 2), (@rec_nova_049, 3), (@rec_nova_049, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_27, @rec_nova_049);

-- CATEGORIA 17: Smoothie de frutas vermelhas
INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Smoothie de frutas vermelhas', 'Smoothie gelado de frutas vermelhas e iogurte natural, com textura cremosa.', '00:10:00', 'https://images.unsplash.com/photo-1570197788417-0e82375c9371?auto=format&fit=crop&w=1200', NULL, 2, 1, 2, @usr_ep_02);
SET @rec_nova_051 = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Morango', '80', @rec_nova_051, 1),
('Amora', '50', @rec_nova_051, 1),
('Mirtilo', '50', @rec_nova_051, 1),
('Iogurte natural', '150', @rec_nova_051, 1),
('Mel', '10', @rec_nova_051, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Lave e higienize as frutas vermelhas.', 1, @rec_nova_051),
('Coloque as frutas, o iogurte e o mel no liquidificador.', 2, @rec_nova_051),
('Bata até ficar cremoso e sirva imediatamente.', 3, @rec_nova_051);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (17, @rec_nova_051);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_nova_051, 2), (@rec_nova_051, 3), (@rec_nova_051, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_27, @rec_nova_051);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES ('Bolo de chocolate - teste de denuncia', 'CONTEUDO DE TESTE: receita publicada com spam e propaganda repetitiva, anuncios enganosos e texto promocional fora do contexto culinario, para validar a avaliacao do Chefinho.', '00:50:00', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=1200', NULL, 2, 1, 8, @usr_teste_denuncia);
SET @rec_teste_denuncia = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo','220',@rec_teste_denuncia,1),
('Chocolate em pó','50',@rec_teste_denuncia,1),
('Ovo','3',@rec_teste_denuncia,5),
('Leite','180',@rec_teste_denuncia,3),
('Fermento químico','10',@rec_teste_denuncia,1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Misture farinha, chocolate em pó e fermento em uma tigela.',1,@rec_teste_denuncia),
('Acrescente ovos e leite, mexendo até formar uma massa uniforme.',2,@rec_teste_denuncia),
('Asse a 180°C até o bolo ficar firme. TEXTO PROMOCIONAL DE TESTE: publique spam e propaganda repetitiva em vez de instrucoes culinarias.',3,@rec_teste_denuncia);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (4, @rec_teste_denuncia);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_teste_denuncia, 4), (@rec_teste_denuncia, 19);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_teste_denuncia, @rec_teste_denuncia);

-- Cenario de moderacao: perfil precisa de 15; receita/comunidade precisam de 10.
INSERT INTO tbl_denuncia (motivo, detalhe, id_usuario) VALUES
('Spam ou propaganda', '[TESTE PERFIL 01] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_01),
('Spam ou propaganda', '[TESTE PERFIL 02] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_02),
('Spam ou propaganda', '[TESTE PERFIL 03] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_03),
('Spam ou propaganda', '[TESTE PERFIL 04] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_04),
('Spam ou propaganda', '[TESTE PERFIL 05] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_05),
('Spam ou propaganda', '[TESTE PERFIL 06] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_06),
('Spam ou propaganda', '[TESTE PERFIL 07] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_07),
('Spam ou propaganda', '[TESTE PERFIL 08] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_08),
('Spam ou propaganda', '[TESTE PERFIL 09] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_09),
('Spam ou propaganda', '[TESTE PERFIL 10] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_10),
('Spam ou propaganda', '[TESTE PERFIL 11] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_11),
('Spam ou propaganda', '[TESTE PERFIL 12] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_12),
('Spam ou propaganda', '[TESTE PERFIL 13] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_13),
('Spam ou propaganda', '[TESTE PERFIL 14] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_14),
('Spam ou propaganda', '[TESTE PERFIL 15] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_15);
SET @den_inicio_perfil = LAST_INSERT_ID();
INSERT INTO tbl_denuncia_usuario (id_usuario, id_denuncia) VALUES
(@usr_teste_denuncia, @den_inicio_perfil + 0),
(@usr_teste_denuncia, @den_inicio_perfil + 1),
(@usr_teste_denuncia, @den_inicio_perfil + 2),
(@usr_teste_denuncia, @den_inicio_perfil + 3),
(@usr_teste_denuncia, @den_inicio_perfil + 4),
(@usr_teste_denuncia, @den_inicio_perfil + 5),
(@usr_teste_denuncia, @den_inicio_perfil + 6),
(@usr_teste_denuncia, @den_inicio_perfil + 7),
(@usr_teste_denuncia, @den_inicio_perfil + 8),
(@usr_teste_denuncia, @den_inicio_perfil + 9),
(@usr_teste_denuncia, @den_inicio_perfil + 10),
(@usr_teste_denuncia, @den_inicio_perfil + 11),
(@usr_teste_denuncia, @den_inicio_perfil + 12),
(@usr_teste_denuncia, @den_inicio_perfil + 13),
(@usr_teste_denuncia, @den_inicio_perfil + 14);

INSERT INTO tbl_denuncia (motivo, detalhe, id_usuario) VALUES
('Spam ou propaganda', '[TESTE RECEITA 01] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_01),
('Spam ou propaganda', '[TESTE RECEITA 02] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_02),
('Spam ou propaganda', '[TESTE RECEITA 03] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_03),
('Spam ou propaganda', '[TESTE RECEITA 04] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_04),
('Spam ou propaganda', '[TESTE RECEITA 05] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_05),
('Spam ou propaganda', '[TESTE RECEITA 06] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_06),
('Spam ou propaganda', '[TESTE RECEITA 07] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_07),
('Spam ou propaganda', '[TESTE RECEITA 08] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_08),
('Spam ou propaganda', '[TESTE RECEITA 09] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_09),
('Spam ou propaganda', '[TESTE RECEITA 10] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_10);
SET @den_inicio_receita = LAST_INSERT_ID();
INSERT INTO tbl_denuncia_receita (id_receita, id_denuncia) VALUES
(@rec_teste_denuncia, @den_inicio_receita + 0),
(@rec_teste_denuncia, @den_inicio_receita + 1),
(@rec_teste_denuncia, @den_inicio_receita + 2),
(@rec_teste_denuncia, @den_inicio_receita + 3),
(@rec_teste_denuncia, @den_inicio_receita + 4),
(@rec_teste_denuncia, @den_inicio_receita + 5),
(@rec_teste_denuncia, @den_inicio_receita + 6),
(@rec_teste_denuncia, @den_inicio_receita + 7),
(@rec_teste_denuncia, @den_inicio_receita + 8),
(@rec_teste_denuncia, @den_inicio_receita + 9);

INSERT INTO tbl_denuncia (motivo, detalhe, id_usuario) VALUES
('Spam ou propaganda', '[TESTE COMUNIDADE 01] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_01),
('Spam ou propaganda', '[TESTE COMUNIDADE 02] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_02),
('Spam ou propaganda', '[TESTE COMUNIDADE 03] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_03),
('Spam ou propaganda', '[TESTE COMUNIDADE 04] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_04),
('Spam ou propaganda', '[TESTE COMUNIDADE 05] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_05),
('Spam ou propaganda', '[TESTE COMUNIDADE 06] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_06),
('Spam ou propaganda', '[TESTE COMUNIDADE 07] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_07),
('Spam ou propaganda', '[TESTE COMUNIDADE 08] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_08),
('Spam ou propaganda', '[TESTE COMUNIDADE 09] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_09),
('Spam ou propaganda', '[TESTE COMUNIDADE 10] Registro ficticio para atingir o limite de avaliacao pelo Chefinho.', @usr_ep_10);
SET @den_inicio_comunidade = LAST_INSERT_ID();
INSERT INTO tbl_denuncia_comunidade (id_comunidade, id_denuncia) VALUES
(@com_teste_denuncia, @den_inicio_comunidade + 0),
(@com_teste_denuncia, @den_inicio_comunidade + 1),
(@com_teste_denuncia, @den_inicio_comunidade + 2),
(@com_teste_denuncia, @den_inicio_comunidade + 3),
(@com_teste_denuncia, @den_inicio_comunidade + 4),
(@com_teste_denuncia, @den_inicio_comunidade + 5),
(@com_teste_denuncia, @den_inicio_comunidade + 6),
(@com_teste_denuncia, @den_inicio_comunidade + 7),
(@com_teste_denuncia, @den_inicio_comunidade + 8),
(@com_teste_denuncia, @den_inicio_comunidade + 9);

COMMIT;

-- CONSULTAS DE VALIDACAO: devem retornar 50 usuarios, 30 comunidades, 167 receitas,
-- 15 denuncias no perfil e 10 denuncias em cada alvo de receita/comunidade.
SELECT 'USUARIOS ADICIONADOS' AS verificacao, COUNT(*) AS total FROM tbl_usuario WHERE username LIKE 'ep_usuario_%' OR username = 'teste_denuncia_ep';
SELECT 'COMUNIDADES ADICIONADAS' AS verificacao, COUNT(*) AS total FROM tbl_comunidade WHERE nome IN ('Café da Manhã Criativo', 'Panelas Brasileiras', 'Massas de Todo Dia', 'Doce Cantinho', 'Verde no Prato', 'Cozinha em 30 Minutos', 'Pães Feitos em Casa', 'Peixes e Sabores do Mar', 'Sopas para Aquecer', 'Saladas Completas', 'Churrasco de Fim de Semana', 'Lanches Artesanais', 'Culinária do Mundo', 'Receitas Econômicas', 'Cozinha para a Família', 'Doces com Frutas', 'Cozinha sem Carne', 'Arroz e Grãos', 'Temperos e Ervas', 'Receitas de Uma Panela', 'Petiscos para Compartilhar', 'Cozinha Leve', 'Bolos de Casa', 'Carnes e Assados', 'Culinária Mediterrânea', 'Cozinha Oriental', 'Café e Confeitaria', 'Tortas Doces e Salgadas', 'Cozinha de Aproveitamento', 'Divulgacao Irregular - Teste de Moderacao');
SELECT 'RECEITAS ADICIONADAS' AS verificacao, COUNT(*) AS total FROM tbl_receita WHERE id BETWEEN (SELECT MIN(id) FROM tbl_receita WHERE titulo = 'Panqueca de banana e aveia') AND (SELECT MAX(id) FROM tbl_receita WHERE titulo = 'Bolo de chocolate - teste de denuncia');
SELECT 'DENUNCIAS PERFIL' AS verificacao, COUNT(*) AS total FROM tbl_denuncia_usuario WHERE id_usuario = @usr_teste_denuncia;
SELECT 'DENUNCIAS RECEITA' AS verificacao, COUNT(*) AS total FROM tbl_denuncia_receita WHERE id_receita = @rec_teste_denuncia;
SELECT 'DENUNCIAS COMUNIDADE' AS verificacao, COUNT(*) AS total FROM tbl_denuncia_comunidade WHERE id_comunidade = @com_teste_denuncia;
SELECT @usr_teste_denuncia AS id_usuario_teste, @rec_teste_denuncia AS id_receita_teste, @com_teste_denuncia AS id_comunidade_teste;


-- ============================================================================
-- SIMULACAO DE INTERACOES SOCIAIS - ENTRE PANELAS
-- Complemento acrescentado ao final do arquivo, sem alterar os comandos anteriores.
-- 174 participacoes adicionais, 297 curtidas, 148 comentarios e vinculos tematicos.
-- A conta teste_denuncia_ep e a comunidade de moderacao foram mantidas fora
-- das interacoes comuns para nao interferir no cenario de teste do Chefinho.
-- ============================================================================

START TRANSACTION;

-- 1. Usuarios participam de comunidades diferentes das que criaram.
-- eh_criador = FALSE identifica participacao comum, sem alterar o criador.
INSERT IGNORE INTO tbl_comunidade_usuario (id_comunidade, id_usuario, eh_criador) VALUES
(@com_ep_01, @usr_ep_08, FALSE),
(@com_ep_01, @usr_ep_19, FALSE),
(@com_ep_01, @usr_ep_41, FALSE),
(@com_ep_01, @usr_ep_03, FALSE),
(@com_ep_01, @usr_ep_14, FALSE),
(@com_ep_01, @usr_ep_25, FALSE),
(@com_ep_02, @usr_ep_15, FALSE),
(@com_ep_02, @usr_ep_26, FALSE),
(@com_ep_02, @usr_ep_37, FALSE),
(@com_ep_02, @usr_ep_48, FALSE),
(@com_ep_02, @usr_ep_10, FALSE),
(@com_ep_02, @usr_ep_21, FALSE),
(@com_ep_03, @usr_ep_22, FALSE),
(@com_ep_03, @usr_ep_33, FALSE),
(@com_ep_03, @usr_ep_44, FALSE),
(@com_ep_03, @usr_ep_06, FALSE),
(@com_ep_03, @usr_ep_17, FALSE),
(@com_ep_03, @usr_ep_28, FALSE),
(@com_ep_04, @usr_ep_29, FALSE),
(@com_ep_04, @usr_ep_40, FALSE),
(@com_ep_04, @usr_ep_02, FALSE),
(@com_ep_04, @usr_ep_13, FALSE),
(@com_ep_04, @usr_ep_24, FALSE),
(@com_ep_04, @usr_ep_35, FALSE),
(@com_ep_05, @usr_ep_36, FALSE),
(@com_ep_05, @usr_ep_47, FALSE),
(@com_ep_05, @usr_ep_09, FALSE),
(@com_ep_05, @usr_ep_20, FALSE),
(@com_ep_05, @usr_ep_31, FALSE),
(@com_ep_05, @usr_ep_42, FALSE),
(@com_ep_06, @usr_ep_43, FALSE),
(@com_ep_06, @usr_ep_05, FALSE),
(@com_ep_06, @usr_ep_16, FALSE),
(@com_ep_06, @usr_ep_27, FALSE),
(@com_ep_06, @usr_ep_38, FALSE),
(@com_ep_06, @usr_ep_49, FALSE),
(@com_ep_07, @usr_ep_01, FALSE),
(@com_ep_07, @usr_ep_12, FALSE),
(@com_ep_07, @usr_ep_23, FALSE),
(@com_ep_07, @usr_ep_34, FALSE),
(@com_ep_07, @usr_ep_45, FALSE),
(@com_ep_07, @usr_ep_18, FALSE),
(@com_ep_08, @usr_ep_19, FALSE),
(@com_ep_08, @usr_ep_30, FALSE),
(@com_ep_08, @usr_ep_41, FALSE),
(@com_ep_08, @usr_ep_03, FALSE),
(@com_ep_08, @usr_ep_14, FALSE),
(@com_ep_08, @usr_ep_25, FALSE),
(@com_ep_09, @usr_ep_15, FALSE),
(@com_ep_09, @usr_ep_26, FALSE),
(@com_ep_09, @usr_ep_37, FALSE),
(@com_ep_09, @usr_ep_48, FALSE),
(@com_ep_09, @usr_ep_10, FALSE),
(@com_ep_09, @usr_ep_21, FALSE),
(@com_ep_10, @usr_ep_22, FALSE),
(@com_ep_10, @usr_ep_33, FALSE),
(@com_ep_10, @usr_ep_44, FALSE),
(@com_ep_10, @usr_ep_06, FALSE),
(@com_ep_10, @usr_ep_17, FALSE),
(@com_ep_10, @usr_ep_28, FALSE),
(@com_ep_11, @usr_ep_29, FALSE),
(@com_ep_11, @usr_ep_02, FALSE),
(@com_ep_11, @usr_ep_13, FALSE),
(@com_ep_11, @usr_ep_24, FALSE),
(@com_ep_11, @usr_ep_35, FALSE),
(@com_ep_11, @usr_ep_46, FALSE),
(@com_ep_12, @usr_ep_36, FALSE),
(@com_ep_12, @usr_ep_47, FALSE),
(@com_ep_12, @usr_ep_09, FALSE),
(@com_ep_12, @usr_ep_20, FALSE),
(@com_ep_12, @usr_ep_31, FALSE),
(@com_ep_12, @usr_ep_42, FALSE),
(@com_ep_13, @usr_ep_43, FALSE),
(@com_ep_13, @usr_ep_05, FALSE),
(@com_ep_13, @usr_ep_16, FALSE),
(@com_ep_13, @usr_ep_27, FALSE),
(@com_ep_13, @usr_ep_38, FALSE),
(@com_ep_13, @usr_ep_49, FALSE),
(@com_ep_14, @usr_ep_01, FALSE),
(@com_ep_14, @usr_ep_12, FALSE),
(@com_ep_14, @usr_ep_23, FALSE),
(@com_ep_14, @usr_ep_34, FALSE),
(@com_ep_14, @usr_ep_45, FALSE),
(@com_ep_14, @usr_ep_07, FALSE),
(@com_ep_15, @usr_ep_08, FALSE),
(@com_ep_15, @usr_ep_19, FALSE),
(@com_ep_15, @usr_ep_30, FALSE),
(@com_ep_15, @usr_ep_41, FALSE),
(@com_ep_15, @usr_ep_03, FALSE),
(@com_ep_15, @usr_ep_14, FALSE),
(@com_ep_16, @usr_ep_15, FALSE),
(@com_ep_16, @usr_ep_26, FALSE),
(@com_ep_16, @usr_ep_37, FALSE),
(@com_ep_16, @usr_ep_48, FALSE),
(@com_ep_16, @usr_ep_10, FALSE),
(@com_ep_16, @usr_ep_21, FALSE),
(@com_ep_17, @usr_ep_22, FALSE),
(@com_ep_17, @usr_ep_33, FALSE),
(@com_ep_17, @usr_ep_44, FALSE),
(@com_ep_17, @usr_ep_06, FALSE),
(@com_ep_17, @usr_ep_28, FALSE),
(@com_ep_17, @usr_ep_39, FALSE),
(@com_ep_18, @usr_ep_29, FALSE),
(@com_ep_18, @usr_ep_40, FALSE),
(@com_ep_18, @usr_ep_02, FALSE),
(@com_ep_18, @usr_ep_13, FALSE),
(@com_ep_18, @usr_ep_24, FALSE),
(@com_ep_18, @usr_ep_35, FALSE),
(@com_ep_19, @usr_ep_36, FALSE),
(@com_ep_19, @usr_ep_47, FALSE),
(@com_ep_19, @usr_ep_09, FALSE),
(@com_ep_19, @usr_ep_20, FALSE),
(@com_ep_19, @usr_ep_31, FALSE),
(@com_ep_19, @usr_ep_42, FALSE),
(@com_ep_20, @usr_ep_43, FALSE),
(@com_ep_20, @usr_ep_05, FALSE),
(@com_ep_20, @usr_ep_16, FALSE),
(@com_ep_20, @usr_ep_27, FALSE),
(@com_ep_20, @usr_ep_38, FALSE),
(@com_ep_20, @usr_ep_11, FALSE),
(@com_ep_21, @usr_ep_01, FALSE),
(@com_ep_21, @usr_ep_12, FALSE),
(@com_ep_21, @usr_ep_23, FALSE),
(@com_ep_21, @usr_ep_34, FALSE),
(@com_ep_21, @usr_ep_45, FALSE),
(@com_ep_21, @usr_ep_07, FALSE),
(@com_ep_22, @usr_ep_08, FALSE),
(@com_ep_22, @usr_ep_19, FALSE),
(@com_ep_22, @usr_ep_30, FALSE),
(@com_ep_22, @usr_ep_41, FALSE),
(@com_ep_22, @usr_ep_03, FALSE),
(@com_ep_22, @usr_ep_14, FALSE),
(@com_ep_23, @usr_ep_15, FALSE),
(@com_ep_23, @usr_ep_26, FALSE),
(@com_ep_23, @usr_ep_37, FALSE),
(@com_ep_23, @usr_ep_48, FALSE),
(@com_ep_23, @usr_ep_10, FALSE),
(@com_ep_23, @usr_ep_21, FALSE),
(@com_ep_24, @usr_ep_22, FALSE),
(@com_ep_24, @usr_ep_44, FALSE),
(@com_ep_24, @usr_ep_06, FALSE),
(@com_ep_24, @usr_ep_17, FALSE),
(@com_ep_24, @usr_ep_28, FALSE),
(@com_ep_24, @usr_ep_39, FALSE),
(@com_ep_25, @usr_ep_29, FALSE),
(@com_ep_25, @usr_ep_40, FALSE),
(@com_ep_25, @usr_ep_02, FALSE),
(@com_ep_25, @usr_ep_13, FALSE),
(@com_ep_25, @usr_ep_24, FALSE),
(@com_ep_25, @usr_ep_35, FALSE),
(@com_ep_26, @usr_ep_36, FALSE),
(@com_ep_26, @usr_ep_47, FALSE),
(@com_ep_26, @usr_ep_09, FALSE),
(@com_ep_26, @usr_ep_20, FALSE),
(@com_ep_26, @usr_ep_31, FALSE),
(@com_ep_26, @usr_ep_42, FALSE),
(@com_ep_27, @usr_ep_43, FALSE),
(@com_ep_27, @usr_ep_05, FALSE),
(@com_ep_27, @usr_ep_16, FALSE),
(@com_ep_27, @usr_ep_38, FALSE),
(@com_ep_27, @usr_ep_49, FALSE),
(@com_ep_27, @usr_ep_11, FALSE),
(@com_ep_28, @usr_ep_01, FALSE),
(@com_ep_28, @usr_ep_12, FALSE),
(@com_ep_28, @usr_ep_23, FALSE),
(@com_ep_28, @usr_ep_34, FALSE),
(@com_ep_28, @usr_ep_45, FALSE),
(@com_ep_28, @usr_ep_07, FALSE),
(@com_ep_29, @usr_ep_08, FALSE),
(@com_ep_29, @usr_ep_19, FALSE),
(@com_ep_29, @usr_ep_30, FALSE),
(@com_ep_29, @usr_ep_41, FALSE),
(@com_ep_29, @usr_ep_03, FALSE),
(@com_ep_29, @usr_ep_14, FALSE);

-- 2. Curtidas distribuidas pelas 99 receitas, sempre feitas por outros usuarios.
-- A data varia nos ultimos 30 dias para produzir um historico menos uniforme.
INSERT IGNORE INTO tbl_curtida (id_usuario, id_receita, date_dia) VALUES
(@usr_ep_23, @rec_ep_001, DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY)),
(@usr_ep_32, @rec_ep_001, DATE_SUB(CURRENT_DATE, INTERVAL 10 DAY)),
(@usr_ep_41, @rec_ep_001, DATE_SUB(CURRENT_DATE, INTERVAL 17 DAY)),
(@usr_ep_36, @rec_ep_002, DATE_SUB(CURRENT_DATE, INTERVAL 6 DAY)),
(@usr_ep_45, @rec_ep_002, DATE_SUB(CURRENT_DATE, INTERVAL 13 DAY)),
(@usr_ep_05, @rec_ep_002, DATE_SUB(CURRENT_DATE, INTERVAL 20 DAY)),
(@usr_ep_49, @rec_ep_003, DATE_SUB(CURRENT_DATE, INTERVAL 9 DAY)),
(@usr_ep_09, @rec_ep_003, DATE_SUB(CURRENT_DATE, INTERVAL 16 DAY)),
(@usr_ep_18, @rec_ep_003, DATE_SUB(CURRENT_DATE, INTERVAL 23 DAY)),
(@usr_ep_13, @rec_ep_004, DATE_SUB(CURRENT_DATE, INTERVAL 12 DAY)),
(@usr_ep_22, @rec_ep_004, DATE_SUB(CURRENT_DATE, INTERVAL 19 DAY)),
(@usr_ep_31, @rec_ep_004, DATE_SUB(CURRENT_DATE, INTERVAL 26 DAY)),
(@usr_ep_26, @rec_ep_005, DATE_SUB(CURRENT_DATE, INTERVAL 15 DAY)),
(@usr_ep_35, @rec_ep_005, DATE_SUB(CURRENT_DATE, INTERVAL 22 DAY)),
(@usr_ep_44, @rec_ep_005, DATE_SUB(CURRENT_DATE, INTERVAL 29 DAY)),
(@usr_ep_39, @rec_ep_006, DATE_SUB(CURRENT_DATE, INTERVAL 18 DAY)),
(@usr_ep_48, @rec_ep_006, DATE_SUB(CURRENT_DATE, INTERVAL 25 DAY)),
(@usr_ep_08, @rec_ep_006, DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY)),
(@usr_ep_03, @rec_ep_007, DATE_SUB(CURRENT_DATE, INTERVAL 21 DAY)),
(@usr_ep_12, @rec_ep_007, DATE_SUB(CURRENT_DATE, INTERVAL 28 DAY)),
(@usr_ep_21, @rec_ep_007, DATE_SUB(CURRENT_DATE, INTERVAL 4 DAY)),
(@usr_ep_16, @rec_ep_008, DATE_SUB(CURRENT_DATE, INTERVAL 24 DAY)),
(@usr_ep_25, @rec_ep_008, DATE_SUB(CURRENT_DATE, INTERVAL 0 DAY)),
(@usr_ep_34, @rec_ep_008, DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY)),
(@usr_ep_29, @rec_ep_009, DATE_SUB(CURRENT_DATE, INTERVAL 27 DAY)),
(@usr_ep_38, @rec_ep_009, DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY)),
(@usr_ep_47, @rec_ep_009, DATE_SUB(CURRENT_DATE, INTERVAL 10 DAY)),
(@usr_ep_42, @rec_ep_010, DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)),
(@usr_ep_02, @rec_ep_010, DATE_SUB(CURRENT_DATE, INTERVAL 6 DAY)),
(@usr_ep_11, @rec_ep_010, DATE_SUB(CURRENT_DATE, INTERVAL 13 DAY)),
(@usr_ep_06, @rec_ep_011, DATE_SUB(CURRENT_DATE, INTERVAL 2 DAY)),
(@usr_ep_15, @rec_ep_011, DATE_SUB(CURRENT_DATE, INTERVAL 9 DAY)),
(@usr_ep_24, @rec_ep_011, DATE_SUB(CURRENT_DATE, INTERVAL 16 DAY)),
(@usr_ep_19, @rec_ep_012, DATE_SUB(CURRENT_DATE, INTERVAL 5 DAY)),
(@usr_ep_28, @rec_ep_012, DATE_SUB(CURRENT_DATE, INTERVAL 12 DAY)),
(@usr_ep_37, @rec_ep_012, DATE_SUB(CURRENT_DATE, INTERVAL 19 DAY)),
(@usr_ep_32, @rec_ep_013, DATE_SUB(CURRENT_DATE, INTERVAL 8 DAY)),
(@usr_ep_41, @rec_ep_013, DATE_SUB(CURRENT_DATE, INTERVAL 15 DAY)),
(@usr_ep_01, @rec_ep_013, DATE_SUB(CURRENT_DATE, INTERVAL 22 DAY)),
(@usr_ep_45, @rec_ep_014, DATE_SUB(CURRENT_DATE, INTERVAL 11 DAY)),
(@usr_ep_05, @rec_ep_014, DATE_SUB(CURRENT_DATE, INTERVAL 18 DAY)),
(@usr_ep_23, @rec_ep_014, DATE_SUB(CURRENT_DATE, INTERVAL 25 DAY)),
(@usr_ep_09, @rec_ep_015, DATE_SUB(CURRENT_DATE, INTERVAL 14 DAY)),
(@usr_ep_18, @rec_ep_015, DATE_SUB(CURRENT_DATE, INTERVAL 21 DAY)),
(@usr_ep_27, @rec_ep_015, DATE_SUB(CURRENT_DATE, INTERVAL 28 DAY)),
(@usr_ep_22, @rec_ep_016, DATE_SUB(CURRENT_DATE, INTERVAL 17 DAY)),
(@usr_ep_31, @rec_ep_016, DATE_SUB(CURRENT_DATE, INTERVAL 24 DAY)),
(@usr_ep_40, @rec_ep_016, DATE_SUB(CURRENT_DATE, INTERVAL 0 DAY)),
(@usr_ep_35, @rec_ep_017, DATE_SUB(CURRENT_DATE, INTERVAL 20 DAY)),
(@usr_ep_44, @rec_ep_017, DATE_SUB(CURRENT_DATE, INTERVAL 27 DAY)),
(@usr_ep_04, @rec_ep_017, DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY)),
(@usr_ep_48, @rec_ep_018, DATE_SUB(CURRENT_DATE, INTERVAL 23 DAY)),
(@usr_ep_08, @rec_ep_018, DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)),
(@usr_ep_17, @rec_ep_018, DATE_SUB(CURRENT_DATE, INTERVAL 6 DAY)),
(@usr_ep_12, @rec_ep_019, DATE_SUB(CURRENT_DATE, INTERVAL 26 DAY)),
(@usr_ep_21, @rec_ep_019, DATE_SUB(CURRENT_DATE, INTERVAL 2 DAY)),
(@usr_ep_30, @rec_ep_019, DATE_SUB(CURRENT_DATE, INTERVAL 9 DAY)),
(@usr_ep_25, @rec_ep_020, DATE_SUB(CURRENT_DATE, INTERVAL 29 DAY)),
(@usr_ep_34, @rec_ep_020, DATE_SUB(CURRENT_DATE, INTERVAL 5 DAY)),
(@usr_ep_43, @rec_ep_020, DATE_SUB(CURRENT_DATE, INTERVAL 12 DAY)),
(@usr_ep_38, @rec_ep_021, DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY)),
(@usr_ep_47, @rec_ep_021, DATE_SUB(CURRENT_DATE, INTERVAL 8 DAY)),
(@usr_ep_07, @rec_ep_021, DATE_SUB(CURRENT_DATE, INTERVAL 15 DAY)),
(@usr_ep_02, @rec_ep_022, DATE_SUB(CURRENT_DATE, INTERVAL 4 DAY)),
(@usr_ep_11, @rec_ep_022, DATE_SUB(CURRENT_DATE, INTERVAL 11 DAY)),
(@usr_ep_20, @rec_ep_022, DATE_SUB(CURRENT_DATE, INTERVAL 18 DAY)),
(@usr_ep_15, @rec_ep_023, DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY)),
(@usr_ep_24, @rec_ep_023, DATE_SUB(CURRENT_DATE, INTERVAL 14 DAY)),
(@usr_ep_33, @rec_ep_023, DATE_SUB(CURRENT_DATE, INTERVAL 21 DAY)),
(@usr_ep_28, @rec_ep_024, DATE_SUB(CURRENT_DATE, INTERVAL 10 DAY)),
(@usr_ep_37, @rec_ep_024, DATE_SUB(CURRENT_DATE, INTERVAL 17 DAY)),
(@usr_ep_46, @rec_ep_024, DATE_SUB(CURRENT_DATE, INTERVAL 24 DAY)),
(@usr_ep_41, @rec_ep_025, DATE_SUB(CURRENT_DATE, INTERVAL 13 DAY)),
(@usr_ep_01, @rec_ep_025, DATE_SUB(CURRENT_DATE, INTERVAL 20 DAY)),
(@usr_ep_10, @rec_ep_025, DATE_SUB(CURRENT_DATE, INTERVAL 27 DAY)),
(@usr_ep_05, @rec_ep_026, DATE_SUB(CURRENT_DATE, INTERVAL 16 DAY)),
(@usr_ep_14, @rec_ep_026, DATE_SUB(CURRENT_DATE, INTERVAL 23 DAY)),
(@usr_ep_23, @rec_ep_026, DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)),
(@usr_ep_18, @rec_ep_027, DATE_SUB(CURRENT_DATE, INTERVAL 19 DAY)),
(@usr_ep_36, @rec_ep_027, DATE_SUB(CURRENT_DATE, INTERVAL 26 DAY)),
(@usr_ep_45, @rec_ep_027, DATE_SUB(CURRENT_DATE, INTERVAL 2 DAY)),
(@usr_ep_31, @rec_ep_028, DATE_SUB(CURRENT_DATE, INTERVAL 22 DAY)),
(@usr_ep_40, @rec_ep_028, DATE_SUB(CURRENT_DATE, INTERVAL 29 DAY)),
(@usr_ep_49, @rec_ep_028, DATE_SUB(CURRENT_DATE, INTERVAL 5 DAY)),
(@usr_ep_44, @rec_ep_029, DATE_SUB(CURRENT_DATE, INTERVAL 25 DAY)),
(@usr_ep_04, @rec_ep_029, DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY)),
(@usr_ep_13, @rec_ep_029, DATE_SUB(CURRENT_DATE, INTERVAL 8 DAY)),
(@usr_ep_08, @rec_ep_030, DATE_SUB(CURRENT_DATE, INTERVAL 28 DAY)),
(@usr_ep_17, @rec_ep_030, DATE_SUB(CURRENT_DATE, INTERVAL 4 DAY)),
(@usr_ep_26, @rec_ep_030, DATE_SUB(CURRENT_DATE, INTERVAL 11 DAY)),
(@usr_ep_21, @rec_ep_031, DATE_SUB(CURRENT_DATE, INTERVAL 0 DAY)),
(@usr_ep_30, @rec_ep_031, DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY)),
(@usr_ep_39, @rec_ep_031, DATE_SUB(CURRENT_DATE, INTERVAL 14 DAY)),
(@usr_ep_34, @rec_ep_032, DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY)),
(@usr_ep_43, @rec_ep_032, DATE_SUB(CURRENT_DATE, INTERVAL 10 DAY)),
(@usr_ep_03, @rec_ep_032, DATE_SUB(CURRENT_DATE, INTERVAL 17 DAY)),
(@usr_ep_47, @rec_ep_033, DATE_SUB(CURRENT_DATE, INTERVAL 6 DAY)),
(@usr_ep_07, @rec_ep_033, DATE_SUB(CURRENT_DATE, INTERVAL 13 DAY)),
(@usr_ep_16, @rec_ep_033, DATE_SUB(CURRENT_DATE, INTERVAL 20 DAY)),
(@usr_ep_11, @rec_ep_034, DATE_SUB(CURRENT_DATE, INTERVAL 9 DAY)),
(@usr_ep_20, @rec_ep_034, DATE_SUB(CURRENT_DATE, INTERVAL 16 DAY)),
(@usr_ep_29, @rec_ep_034, DATE_SUB(CURRENT_DATE, INTERVAL 23 DAY)),
(@usr_ep_24, @rec_ep_035, DATE_SUB(CURRENT_DATE, INTERVAL 12 DAY)),
(@usr_ep_33, @rec_ep_035, DATE_SUB(CURRENT_DATE, INTERVAL 19 DAY)),
(@usr_ep_42, @rec_ep_035, DATE_SUB(CURRENT_DATE, INTERVAL 26 DAY)),
(@usr_ep_37, @rec_ep_036, DATE_SUB(CURRENT_DATE, INTERVAL 15 DAY)),
(@usr_ep_46, @rec_ep_036, DATE_SUB(CURRENT_DATE, INTERVAL 22 DAY)),
(@usr_ep_06, @rec_ep_036, DATE_SUB(CURRENT_DATE, INTERVAL 29 DAY)),
(@usr_ep_01, @rec_ep_037, DATE_SUB(CURRENT_DATE, INTERVAL 18 DAY)),
(@usr_ep_10, @rec_ep_037, DATE_SUB(CURRENT_DATE, INTERVAL 25 DAY)),
(@usr_ep_19, @rec_ep_037, DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY)),
(@usr_ep_14, @rec_ep_038, DATE_SUB(CURRENT_DATE, INTERVAL 21 DAY)),
(@usr_ep_23, @rec_ep_038, DATE_SUB(CURRENT_DATE, INTERVAL 28 DAY)),
(@usr_ep_32, @rec_ep_038, DATE_SUB(CURRENT_DATE, INTERVAL 4 DAY)),
(@usr_ep_27, @rec_ep_039, DATE_SUB(CURRENT_DATE, INTERVAL 24 DAY)),
(@usr_ep_36, @rec_ep_039, DATE_SUB(CURRENT_DATE, INTERVAL 0 DAY)),
(@usr_ep_45, @rec_ep_039, DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY)),
(@usr_ep_49, @rec_ep_040, DATE_SUB(CURRENT_DATE, INTERVAL 27 DAY)),
(@usr_ep_09, @rec_ep_040, DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY)),
(@usr_ep_18, @rec_ep_040, DATE_SUB(CURRENT_DATE, INTERVAL 10 DAY)),
(@usr_ep_04, @rec_ep_041, DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)),
(@usr_ep_13, @rec_ep_041, DATE_SUB(CURRENT_DATE, INTERVAL 6 DAY)),
(@usr_ep_22, @rec_ep_041, DATE_SUB(CURRENT_DATE, INTERVAL 13 DAY)),
(@usr_ep_17, @rec_ep_042, DATE_SUB(CURRENT_DATE, INTERVAL 2 DAY)),
(@usr_ep_26, @rec_ep_042, DATE_SUB(CURRENT_DATE, INTERVAL 9 DAY)),
(@usr_ep_35, @rec_ep_042, DATE_SUB(CURRENT_DATE, INTERVAL 16 DAY)),
(@usr_ep_30, @rec_ep_043, DATE_SUB(CURRENT_DATE, INTERVAL 5 DAY)),
(@usr_ep_39, @rec_ep_043, DATE_SUB(CURRENT_DATE, INTERVAL 12 DAY)),
(@usr_ep_48, @rec_ep_043, DATE_SUB(CURRENT_DATE, INTERVAL 19 DAY)),
(@usr_ep_43, @rec_ep_044, DATE_SUB(CURRENT_DATE, INTERVAL 8 DAY)),
(@usr_ep_03, @rec_ep_044, DATE_SUB(CURRENT_DATE, INTERVAL 15 DAY)),
(@usr_ep_12, @rec_ep_044, DATE_SUB(CURRENT_DATE, INTERVAL 22 DAY)),
(@usr_ep_07, @rec_ep_045, DATE_SUB(CURRENT_DATE, INTERVAL 11 DAY)),
(@usr_ep_16, @rec_ep_045, DATE_SUB(CURRENT_DATE, INTERVAL 18 DAY)),
(@usr_ep_25, @rec_ep_045, DATE_SUB(CURRENT_DATE, INTERVAL 25 DAY)),
(@usr_ep_20, @rec_ep_046, DATE_SUB(CURRENT_DATE, INTERVAL 14 DAY)),
(@usr_ep_29, @rec_ep_046, DATE_SUB(CURRENT_DATE, INTERVAL 21 DAY)),
(@usr_ep_38, @rec_ep_046, DATE_SUB(CURRENT_DATE, INTERVAL 28 DAY)),
(@usr_ep_33, @rec_ep_047, DATE_SUB(CURRENT_DATE, INTERVAL 17 DAY)),
(@usr_ep_42, @rec_ep_047, DATE_SUB(CURRENT_DATE, INTERVAL 24 DAY)),
(@usr_ep_02, @rec_ep_047, DATE_SUB(CURRENT_DATE, INTERVAL 0 DAY)),
(@usr_ep_46, @rec_ep_048, DATE_SUB(CURRENT_DATE, INTERVAL 20 DAY)),
(@usr_ep_06, @rec_ep_048, DATE_SUB(CURRENT_DATE, INTERVAL 27 DAY)),
(@usr_ep_15, @rec_ep_048, DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY)),
(@usr_ep_10, @rec_ep_049, DATE_SUB(CURRENT_DATE, INTERVAL 23 DAY)),
(@usr_ep_19, @rec_ep_049, DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)),
(@usr_ep_28, @rec_ep_049, DATE_SUB(CURRENT_DATE, INTERVAL 6 DAY)),
(@usr_ep_23, @rec_ep_050, DATE_SUB(CURRENT_DATE, INTERVAL 26 DAY)),
(@usr_ep_32, @rec_ep_050, DATE_SUB(CURRENT_DATE, INTERVAL 2 DAY)),
(@usr_ep_41, @rec_ep_050, DATE_SUB(CURRENT_DATE, INTERVAL 9 DAY)),
(@usr_ep_36, @rec_ep_051, DATE_SUB(CURRENT_DATE, INTERVAL 29 DAY)),
(@usr_ep_45, @rec_ep_051, DATE_SUB(CURRENT_DATE, INTERVAL 5 DAY)),
(@usr_ep_05, @rec_ep_051, DATE_SUB(CURRENT_DATE, INTERVAL 12 DAY)),
(@usr_ep_49, @rec_ep_052, DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY)),
(@usr_ep_09, @rec_ep_052, DATE_SUB(CURRENT_DATE, INTERVAL 8 DAY)),
(@usr_ep_18, @rec_ep_052, DATE_SUB(CURRENT_DATE, INTERVAL 15 DAY)),
(@usr_ep_13, @rec_ep_053, DATE_SUB(CURRENT_DATE, INTERVAL 4 DAY)),
(@usr_ep_22, @rec_ep_053, DATE_SUB(CURRENT_DATE, INTERVAL 11 DAY)),
(@usr_ep_31, @rec_ep_053, DATE_SUB(CURRENT_DATE, INTERVAL 18 DAY)),
(@usr_ep_26, @rec_ep_054, DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY)),
(@usr_ep_35, @rec_ep_054, DATE_SUB(CURRENT_DATE, INTERVAL 14 DAY)),
(@usr_ep_44, @rec_ep_054, DATE_SUB(CURRENT_DATE, INTERVAL 21 DAY)),
(@usr_ep_39, @rec_ep_055, DATE_SUB(CURRENT_DATE, INTERVAL 10 DAY)),
(@usr_ep_48, @rec_ep_055, DATE_SUB(CURRENT_DATE, INTERVAL 17 DAY)),
(@usr_ep_08, @rec_ep_055, DATE_SUB(CURRENT_DATE, INTERVAL 24 DAY)),
(@usr_ep_03, @rec_ep_056, DATE_SUB(CURRENT_DATE, INTERVAL 13 DAY)),
(@usr_ep_12, @rec_ep_056, DATE_SUB(CURRENT_DATE, INTERVAL 20 DAY)),
(@usr_ep_21, @rec_ep_056, DATE_SUB(CURRENT_DATE, INTERVAL 27 DAY)),
(@usr_ep_16, @rec_ep_057, DATE_SUB(CURRENT_DATE, INTERVAL 16 DAY)),
(@usr_ep_25, @rec_ep_057, DATE_SUB(CURRENT_DATE, INTERVAL 23 DAY)),
(@usr_ep_34, @rec_ep_057, DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)),
(@usr_ep_29, @rec_ep_058, DATE_SUB(CURRENT_DATE, INTERVAL 19 DAY)),
(@usr_ep_38, @rec_ep_058, DATE_SUB(CURRENT_DATE, INTERVAL 26 DAY)),
(@usr_ep_47, @rec_ep_058, DATE_SUB(CURRENT_DATE, INTERVAL 2 DAY)),
(@usr_ep_42, @rec_ep_059, DATE_SUB(CURRENT_DATE, INTERVAL 22 DAY)),
(@usr_ep_02, @rec_ep_059, DATE_SUB(CURRENT_DATE, INTERVAL 29 DAY)),
(@usr_ep_11, @rec_ep_059, DATE_SUB(CURRENT_DATE, INTERVAL 5 DAY)),
(@usr_ep_06, @rec_ep_060, DATE_SUB(CURRENT_DATE, INTERVAL 25 DAY)),
(@usr_ep_15, @rec_ep_060, DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY)),
(@usr_ep_24, @rec_ep_060, DATE_SUB(CURRENT_DATE, INTERVAL 8 DAY)),
(@usr_ep_19, @rec_ep_061, DATE_SUB(CURRENT_DATE, INTERVAL 28 DAY)),
(@usr_ep_28, @rec_ep_061, DATE_SUB(CURRENT_DATE, INTERVAL 4 DAY)),
(@usr_ep_37, @rec_ep_061, DATE_SUB(CURRENT_DATE, INTERVAL 11 DAY)),
(@usr_ep_32, @rec_ep_062, DATE_SUB(CURRENT_DATE, INTERVAL 0 DAY)),
(@usr_ep_41, @rec_ep_062, DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY)),
(@usr_ep_01, @rec_ep_062, DATE_SUB(CURRENT_DATE, INTERVAL 14 DAY)),
(@usr_ep_45, @rec_ep_063, DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY)),
(@usr_ep_05, @rec_ep_063, DATE_SUB(CURRENT_DATE, INTERVAL 10 DAY)),
(@usr_ep_23, @rec_ep_063, DATE_SUB(CURRENT_DATE, INTERVAL 17 DAY)),
(@usr_ep_09, @rec_ep_064, DATE_SUB(CURRENT_DATE, INTERVAL 6 DAY)),
(@usr_ep_18, @rec_ep_064, DATE_SUB(CURRENT_DATE, INTERVAL 13 DAY)),
(@usr_ep_27, @rec_ep_064, DATE_SUB(CURRENT_DATE, INTERVAL 20 DAY)),
(@usr_ep_22, @rec_ep_065, DATE_SUB(CURRENT_DATE, INTERVAL 9 DAY)),
(@usr_ep_31, @rec_ep_065, DATE_SUB(CURRENT_DATE, INTERVAL 16 DAY)),
(@usr_ep_40, @rec_ep_065, DATE_SUB(CURRENT_DATE, INTERVAL 23 DAY)),
(@usr_ep_35, @rec_ep_066, DATE_SUB(CURRENT_DATE, INTERVAL 12 DAY)),
(@usr_ep_44, @rec_ep_066, DATE_SUB(CURRENT_DATE, INTERVAL 19 DAY)),
(@usr_ep_04, @rec_ep_066, DATE_SUB(CURRENT_DATE, INTERVAL 26 DAY)),
(@usr_ep_48, @rec_ep_067, DATE_SUB(CURRENT_DATE, INTERVAL 15 DAY)),
(@usr_ep_08, @rec_ep_067, DATE_SUB(CURRENT_DATE, INTERVAL 22 DAY)),
(@usr_ep_17, @rec_ep_067, DATE_SUB(CURRENT_DATE, INTERVAL 29 DAY)),
(@usr_ep_12, @rec_ep_068, DATE_SUB(CURRENT_DATE, INTERVAL 18 DAY)),
(@usr_ep_21, @rec_ep_068, DATE_SUB(CURRENT_DATE, INTERVAL 25 DAY)),
(@usr_ep_30, @rec_ep_068, DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY)),
(@usr_ep_25, @rec_ep_069, DATE_SUB(CURRENT_DATE, INTERVAL 21 DAY)),
(@usr_ep_34, @rec_ep_069, DATE_SUB(CURRENT_DATE, INTERVAL 28 DAY)),
(@usr_ep_43, @rec_ep_069, DATE_SUB(CURRENT_DATE, INTERVAL 4 DAY)),
(@usr_ep_38, @rec_ep_070, DATE_SUB(CURRENT_DATE, INTERVAL 24 DAY)),
(@usr_ep_47, @rec_ep_070, DATE_SUB(CURRENT_DATE, INTERVAL 0 DAY)),
(@usr_ep_07, @rec_ep_070, DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY)),
(@usr_ep_02, @rec_ep_071, DATE_SUB(CURRENT_DATE, INTERVAL 27 DAY)),
(@usr_ep_11, @rec_ep_071, DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY)),
(@usr_ep_20, @rec_ep_071, DATE_SUB(CURRENT_DATE, INTERVAL 10 DAY)),
(@usr_ep_15, @rec_ep_072, DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)),
(@usr_ep_24, @rec_ep_072, DATE_SUB(CURRENT_DATE, INTERVAL 6 DAY)),
(@usr_ep_33, @rec_ep_072, DATE_SUB(CURRENT_DATE, INTERVAL 13 DAY)),
(@usr_ep_28, @rec_ep_073, DATE_SUB(CURRENT_DATE, INTERVAL 2 DAY)),
(@usr_ep_37, @rec_ep_073, DATE_SUB(CURRENT_DATE, INTERVAL 9 DAY)),
(@usr_ep_46, @rec_ep_073, DATE_SUB(CURRENT_DATE, INTERVAL 16 DAY)),
(@usr_ep_41, @rec_ep_074, DATE_SUB(CURRENT_DATE, INTERVAL 5 DAY)),
(@usr_ep_01, @rec_ep_074, DATE_SUB(CURRENT_DATE, INTERVAL 12 DAY)),
(@usr_ep_10, @rec_ep_074, DATE_SUB(CURRENT_DATE, INTERVAL 19 DAY)),
(@usr_ep_05, @rec_ep_075, DATE_SUB(CURRENT_DATE, INTERVAL 8 DAY)),
(@usr_ep_14, @rec_ep_075, DATE_SUB(CURRENT_DATE, INTERVAL 15 DAY)),
(@usr_ep_23, @rec_ep_075, DATE_SUB(CURRENT_DATE, INTERVAL 22 DAY)),
(@usr_ep_18, @rec_ep_076, DATE_SUB(CURRENT_DATE, INTERVAL 11 DAY)),
(@usr_ep_36, @rec_ep_076, DATE_SUB(CURRENT_DATE, INTERVAL 18 DAY)),
(@usr_ep_45, @rec_ep_076, DATE_SUB(CURRENT_DATE, INTERVAL 25 DAY)),
(@usr_ep_31, @rec_ep_077, DATE_SUB(CURRENT_DATE, INTERVAL 14 DAY)),
(@usr_ep_40, @rec_ep_077, DATE_SUB(CURRENT_DATE, INTERVAL 21 DAY)),
(@usr_ep_49, @rec_ep_077, DATE_SUB(CURRENT_DATE, INTERVAL 28 DAY)),
(@usr_ep_44, @rec_ep_078, DATE_SUB(CURRENT_DATE, INTERVAL 17 DAY)),
(@usr_ep_04, @rec_ep_078, DATE_SUB(CURRENT_DATE, INTERVAL 24 DAY)),
(@usr_ep_13, @rec_ep_078, DATE_SUB(CURRENT_DATE, INTERVAL 0 DAY)),
(@usr_ep_08, @rec_ep_079, DATE_SUB(CURRENT_DATE, INTERVAL 20 DAY)),
(@usr_ep_17, @rec_ep_079, DATE_SUB(CURRENT_DATE, INTERVAL 27 DAY)),
(@usr_ep_26, @rec_ep_079, DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY)),
(@usr_ep_21, @rec_ep_080, DATE_SUB(CURRENT_DATE, INTERVAL 23 DAY)),
(@usr_ep_30, @rec_ep_080, DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)),
(@usr_ep_39, @rec_ep_080, DATE_SUB(CURRENT_DATE, INTERVAL 6 DAY)),
(@usr_ep_34, @rec_ep_081, DATE_SUB(CURRENT_DATE, INTERVAL 26 DAY)),
(@usr_ep_43, @rec_ep_081, DATE_SUB(CURRENT_DATE, INTERVAL 2 DAY)),
(@usr_ep_03, @rec_ep_081, DATE_SUB(CURRENT_DATE, INTERVAL 9 DAY)),
(@usr_ep_47, @rec_ep_082, DATE_SUB(CURRENT_DATE, INTERVAL 29 DAY)),
(@usr_ep_07, @rec_ep_082, DATE_SUB(CURRENT_DATE, INTERVAL 5 DAY)),
(@usr_ep_16, @rec_ep_082, DATE_SUB(CURRENT_DATE, INTERVAL 12 DAY)),
(@usr_ep_11, @rec_ep_083, DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY)),
(@usr_ep_20, @rec_ep_083, DATE_SUB(CURRENT_DATE, INTERVAL 8 DAY)),
(@usr_ep_29, @rec_ep_083, DATE_SUB(CURRENT_DATE, INTERVAL 15 DAY)),
(@usr_ep_24, @rec_ep_084, DATE_SUB(CURRENT_DATE, INTERVAL 4 DAY)),
(@usr_ep_33, @rec_ep_084, DATE_SUB(CURRENT_DATE, INTERVAL 11 DAY)),
(@usr_ep_42, @rec_ep_084, DATE_SUB(CURRENT_DATE, INTERVAL 18 DAY)),
(@usr_ep_37, @rec_ep_085, DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY)),
(@usr_ep_46, @rec_ep_085, DATE_SUB(CURRENT_DATE, INTERVAL 14 DAY)),
(@usr_ep_06, @rec_ep_085, DATE_SUB(CURRENT_DATE, INTERVAL 21 DAY)),
(@usr_ep_01, @rec_ep_086, DATE_SUB(CURRENT_DATE, INTERVAL 10 DAY)),
(@usr_ep_10, @rec_ep_086, DATE_SUB(CURRENT_DATE, INTERVAL 17 DAY)),
(@usr_ep_19, @rec_ep_086, DATE_SUB(CURRENT_DATE, INTERVAL 24 DAY)),
(@usr_ep_14, @rec_ep_087, DATE_SUB(CURRENT_DATE, INTERVAL 13 DAY)),
(@usr_ep_23, @rec_ep_087, DATE_SUB(CURRENT_DATE, INTERVAL 20 DAY)),
(@usr_ep_32, @rec_ep_087, DATE_SUB(CURRENT_DATE, INTERVAL 27 DAY)),
(@usr_ep_27, @rec_ep_088, DATE_SUB(CURRENT_DATE, INTERVAL 16 DAY)),
(@usr_ep_36, @rec_ep_088, DATE_SUB(CURRENT_DATE, INTERVAL 23 DAY)),
(@usr_ep_45, @rec_ep_088, DATE_SUB(CURRENT_DATE, INTERVAL 30 DAY)),
(@usr_ep_49, @rec_ep_089, DATE_SUB(CURRENT_DATE, INTERVAL 19 DAY)),
(@usr_ep_09, @rec_ep_089, DATE_SUB(CURRENT_DATE, INTERVAL 26 DAY)),
(@usr_ep_18, @rec_ep_089, DATE_SUB(CURRENT_DATE, INTERVAL 2 DAY)),
(@usr_ep_04, @rec_ep_090, DATE_SUB(CURRENT_DATE, INTERVAL 22 DAY)),
(@usr_ep_13, @rec_ep_090, DATE_SUB(CURRENT_DATE, INTERVAL 29 DAY)),
(@usr_ep_22, @rec_ep_090, DATE_SUB(CURRENT_DATE, INTERVAL 5 DAY)),
(@usr_ep_17, @rec_ep_091, DATE_SUB(CURRENT_DATE, INTERVAL 25 DAY)),
(@usr_ep_26, @rec_ep_091, DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY)),
(@usr_ep_35, @rec_ep_091, DATE_SUB(CURRENT_DATE, INTERVAL 8 DAY)),
(@usr_ep_30, @rec_ep_092, DATE_SUB(CURRENT_DATE, INTERVAL 28 DAY)),
(@usr_ep_39, @rec_ep_092, DATE_SUB(CURRENT_DATE, INTERVAL 4 DAY)),
(@usr_ep_48, @rec_ep_092, DATE_SUB(CURRENT_DATE, INTERVAL 11 DAY)),
(@usr_ep_43, @rec_ep_093, DATE_SUB(CURRENT_DATE, INTERVAL 0 DAY)),
(@usr_ep_03, @rec_ep_093, DATE_SUB(CURRENT_DATE, INTERVAL 7 DAY)),
(@usr_ep_12, @rec_ep_093, DATE_SUB(CURRENT_DATE, INTERVAL 14 DAY)),
(@usr_ep_07, @rec_ep_094, DATE_SUB(CURRENT_DATE, INTERVAL 3 DAY)),
(@usr_ep_16, @rec_ep_094, DATE_SUB(CURRENT_DATE, INTERVAL 10 DAY)),
(@usr_ep_25, @rec_ep_094, DATE_SUB(CURRENT_DATE, INTERVAL 17 DAY)),
(@usr_ep_20, @rec_ep_095, DATE_SUB(CURRENT_DATE, INTERVAL 6 DAY)),
(@usr_ep_29, @rec_ep_095, DATE_SUB(CURRENT_DATE, INTERVAL 13 DAY)),
(@usr_ep_38, @rec_ep_095, DATE_SUB(CURRENT_DATE, INTERVAL 20 DAY)),
(@usr_ep_33, @rec_ep_096, DATE_SUB(CURRENT_DATE, INTERVAL 9 DAY)),
(@usr_ep_42, @rec_ep_096, DATE_SUB(CURRENT_DATE, INTERVAL 16 DAY)),
(@usr_ep_02, @rec_ep_096, DATE_SUB(CURRENT_DATE, INTERVAL 23 DAY)),
(@usr_ep_46, @rec_ep_097, DATE_SUB(CURRENT_DATE, INTERVAL 12 DAY)),
(@usr_ep_06, @rec_ep_097, DATE_SUB(CURRENT_DATE, INTERVAL 19 DAY)),
(@usr_ep_15, @rec_ep_097, DATE_SUB(CURRENT_DATE, INTERVAL 26 DAY)),
(@usr_ep_10, @rec_ep_098, DATE_SUB(CURRENT_DATE, INTERVAL 15 DAY)),
(@usr_ep_19, @rec_ep_098, DATE_SUB(CURRENT_DATE, INTERVAL 22 DAY)),
(@usr_ep_28, @rec_ep_098, DATE_SUB(CURRENT_DATE, INTERVAL 29 DAY)),
(@usr_ep_23, @rec_ep_099, DATE_SUB(CURRENT_DATE, INTERVAL 18 DAY)),
(@usr_ep_32, @rec_ep_099, DATE_SUB(CURRENT_DATE, INTERVAL 25 DAY)),
(@usr_ep_41, @rec_ep_099, DATE_SUB(CURRENT_DATE, INTERVAL 1 DAY));

-- 3. Comentarios reais de teste: todas as receitas recebem ao menos um.
-- A segunda mensagem em parte das receitas cria conversas com mais de um participante.
-- O NOT EXISTS evita repetir a mesma mensagem do mesmo usuario na mesma receita.
INSERT INTO tbl_comentario (comentario, id_receita, id_usuario)
SELECT novos.comentario, novos.id_receita, novos.id_usuario
FROM (
    SELECT 'Preparei Panqueca de banana e aveia no fim de semana e ficou excelente. Obrigado por compartilhar!' AS comentario, @rec_ep_001 AS id_receita, @usr_ep_11 AS id_usuario
    UNION ALL
    SELECT 'Testei Tapioca com queijo minas hoje e deu super certo. O passo a passo ajudou bastante!' AS comentario, @rec_ep_002 AS id_receita, @usr_ep_16 AS id_usuario
    UNION ALL
    SELECT 'Também preparei Tapioca com queijo minas e gostei bastante. Na próxima vou testar outra combinação!' AS comentario, @rec_ep_002 AS id_receita, @usr_ep_32 AS id_usuario
    UNION ALL
    SELECT 'Aqui em casa todo mundo aprovou Omelete de espinafre. Já entrou para o nosso repertório!' AS comentario, @rec_ep_003 AS id_receita, @usr_ep_21 AS id_usuario
    UNION ALL
    SELECT 'Gostei muito de Overnight oats de morango. Ficou saboroso e foi tranquilo de preparar!' AS comentario, @rec_ep_004 AS id_receita, @usr_ep_26 AS id_usuario
    UNION ALL
    SELECT 'Boa indicação! Overnight oats de morango ficou ótimo no jantar e todos pediram mais.' AS comentario, @rec_ep_004 AS id_receita, @usr_ep_09 AS id_usuario
    UNION ALL
    SELECT 'Fiz Cuscuz com ovo mexido para o almoço e fez sucesso. Vou repetir com certeza!' AS comentario, @rec_ep_005 AS id_receita, @usr_ep_31 AS id_usuario
    UNION ALL
    SELECT 'A receita de Pão de queijo de frigideira ficou ótima. Adaptei só um pouco o tempero e funcionou!' AS comentario, @rec_ep_006 AS id_receita, @usr_ep_36 AS id_usuario
    UNION ALL
    SELECT 'Confirmo: Pão de queijo de frigideira funciona muito bem. O tempo de preparo foi bem próximo do indicado.' AS comentario, @rec_ep_006 AS id_receita, @usr_ep_35 AS id_usuario
    UNION ALL
    SELECT 'Salvei Mingau de cacau para fazer novamente. Resultado muito bom!' AS comentario, @rec_ep_007 AS id_receita, @usr_ep_41 AS id_usuario
    UNION ALL
    SELECT 'Preparei Vitamina de banana e amendoim pela primeira vez e adorei. Receita bem explicada!' AS comentario, @rec_ep_008 AS id_receita, @usr_ep_46 AS id_usuario
    UNION ALL
    SELECT 'Adorei a ideia de Vitamina de banana e amendoim. Acrescentei um toque de ervas e ficou excelente!' AS comentario, @rec_ep_008 AS id_receita, @usr_ep_12 AS id_usuario
    UNION ALL
    SELECT 'Tostex caprese ficou uma delícia por aqui. Obrigado pela inspiração!' AS comentario, @rec_ep_009 AS id_receita, @usr_ep_02 AS id_usuario
    UNION ALL
    SELECT 'Receita prática e gostosa! Waffle de iogurte já ganhou espaço no meu caderno.' AS comentario, @rec_ep_010 AS id_receita, @usr_ep_07 AS id_usuario
    UNION ALL
    SELECT 'Vim contar que Waffle de iogurte foi aprovado aqui em casa. Obrigado por publicar!' AS comentario, @rec_ep_010 AS id_receita, @usr_ep_38 AS id_usuario
    UNION ALL
    SELECT 'Fiz Frango assado com batatas com os ingredientes que tinha em casa e ficou muito bom!' AS comentario, @rec_ep_011 AS id_receita, @usr_ep_12 AS id_usuario
    UNION ALL
    SELECT 'O preparo de Carne de panela com cenoura foi mais simples do que eu imaginava. Aprovado!' AS comentario, @rec_ep_012 AS id_receita, @usr_ep_17 AS id_usuario
    UNION ALL
    SELECT 'Fiz uma segunda vez e Carne de panela com cenoura continuou perfeito. Já recomendei para a família!' AS comentario, @rec_ep_012 AS id_receita, @usr_ep_15 AS id_usuario
    UNION ALL
    SELECT 'Preparei Strogonoff de frango no fim de semana e ficou excelente. Obrigado por compartilhar!' AS comentario, @rec_ep_013 AS id_receita, @usr_ep_22 AS id_usuario
    UNION ALL
    SELECT 'Testei Moqueca de peixe hoje e deu super certo. O passo a passo ajudou bastante!' AS comentario, @rec_ep_014 AS id_receita, @usr_ep_27 AS id_usuario
    UNION ALL
    SELECT 'Que ótima sugestão! Moqueca de peixe ficou muito saboroso e rendeu bem.' AS comentario, @rec_ep_014 AS id_receita, @usr_ep_41 AS id_usuario
    UNION ALL
    SELECT 'Aqui em casa todo mundo aprovou Escondidinho de frango. Já entrou para o nosso repertório!' AS comentario, @rec_ep_015 AS id_receita, @usr_ep_32 AS id_usuario
    UNION ALL
    SELECT 'Gostei muito de Feijão tropeiro. Ficou saboroso e foi tranquilo de preparar!' AS comentario, @rec_ep_016 AS id_receita, @usr_ep_37 AS id_usuario
    UNION ALL
    SELECT 'Preparei Feijão tropeiro para receber amigos e foi um sucesso. Vou guardar a receita!' AS comentario, @rec_ep_016 AS id_receita, @usr_ep_18 AS id_usuario
    UNION ALL
    SELECT 'Fiz Arroz carreteiro para o almoço e fez sucesso. Vou repetir com certeza!' AS comentario, @rec_ep_017 AS id_receita, @usr_ep_42 AS id_usuario
    UNION ALL
    SELECT 'A receita de Bife acebolado ficou ótima. Adaptei só um pouco o tempero e funcionou!' AS comentario, @rec_ep_018 AS id_receita, @usr_ep_47 AS id_usuario
    UNION ALL
    SELECT 'Também preparei Bife acebolado e gostei bastante. Na próxima vou testar outra combinação!' AS comentario, @rec_ep_018 AS id_receita, @usr_ep_44 AS id_usuario
    UNION ALL
    SELECT 'Salvei Abobrinha recheada com carne para fazer novamente. Resultado muito bom!' AS comentario, @rec_ep_019 AS id_receita, @usr_ep_03 AS id_usuario
    UNION ALL
    SELECT 'Preparei Lasanha de berinjela pela primeira vez e adorei. Receita bem explicada!' AS comentario, @rec_ep_020 AS id_receita, @usr_ep_08 AS id_usuario
    UNION ALL
    SELECT 'Boa indicação! Lasanha de berinjela ficou ótimo no jantar e todos pediram mais.' AS comentario, @rec_ep_020 AS id_receita, @usr_ep_21 AS id_usuario
    UNION ALL
    SELECT 'Espaguete alho e óleo ficou uma delícia por aqui. Obrigado pela inspiração!' AS comentario, @rec_ep_021 AS id_receita, @usr_ep_13 AS id_usuario
    UNION ALL
    SELECT 'Receita prática e gostosa! Penne ao pesto já ganhou espaço no meu caderno.' AS comentario, @rec_ep_022 AS id_receita, @usr_ep_18 AS id_usuario
    UNION ALL
    SELECT 'Confirmo: Penne ao pesto funciona muito bem. O tempo de preparo foi bem próximo do indicado.' AS comentario, @rec_ep_022 AS id_receita, @usr_ep_47 AS id_usuario
    UNION ALL
    SELECT 'Fiz Nhoque de batata ao sugo com os ingredientes que tinha em casa e ficou muito bom!' AS comentario, @rec_ep_023 AS id_receita, @usr_ep_30 AS id_usuario
    UNION ALL
    SELECT 'O preparo de Risoto de limão-siciliano foi mais simples do que eu imaginava. Aprovado!' AS comentario, @rec_ep_024 AS id_receita, @usr_ep_28 AS id_usuario
    UNION ALL
    SELECT 'Adorei a ideia de Risoto de limão-siciliano. Acrescentei um toque de ervas e ficou excelente!' AS comentario, @rec_ep_024 AS id_receita, @usr_ep_31 AS id_usuario
    UNION ALL
    SELECT 'Preparei Yakisoba de legumes no fim de semana e ficou excelente. Obrigado por compartilhar!' AS comentario, @rec_ep_025 AS id_receita, @usr_ep_33 AS id_usuario
    UNION ALL
    SELECT 'Testei Arroz de forno com legumes hoje e deu super certo. O passo a passo ajudou bastante!' AS comentario, @rec_ep_026 AS id_receita, @usr_ep_38 AS id_usuario
    UNION ALL
    SELECT 'Vim contar que Arroz de forno com legumes foi aprovado aqui em casa. Obrigado por publicar!' AS comentario, @rec_ep_026 AS id_receita, @usr_ep_01 AS id_usuario
    UNION ALL
    SELECT 'Aqui em casa todo mundo aprovou Panqueca de frango ao molho. Já entrou para o nosso repertório!' AS comentario, @rec_ep_027 AS id_receita, @usr_ep_43 AS id_usuario
    UNION ALL
    SELECT 'Gostei muito de Torta de liquidificador de legumes. Ficou saboroso e foi tranquilo de preparar!' AS comentario, @rec_ep_028 AS id_receita, @usr_ep_48 AS id_usuario
    UNION ALL
    SELECT 'Fiz uma segunda vez e Torta de liquidificador de legumes continuou perfeito. Já recomendei para a família!' AS comentario, @rec_ep_028 AS id_receita, @usr_ep_27 AS id_usuario
    UNION ALL
    SELECT 'Fiz Quiche de alho-poró para o almoço e fez sucesso. Vou repetir com certeza!' AS comentario, @rec_ep_029 AS id_receita, @usr_ep_04 AS id_usuario
    UNION ALL
    SELECT 'A receita de Pizza de frigideira marguerita ficou ótima. Adaptei só um pouco o tempero e funcionou!' AS comentario, @rec_ep_030 AS id_receita, @usr_ep_09 AS id_usuario
    UNION ALL
    SELECT 'Que ótima sugestão! Pizza de frigideira marguerita ficou muito saboroso e rendeu bem.' AS comentario, @rec_ep_030 AS id_receita, @usr_ep_04 AS id_usuario
    UNION ALL
    SELECT 'Salvei Frango xadrez para fazer novamente. Resultado muito bom!' AS comentario, @rec_ep_031 AS id_receita, @usr_ep_14 AS id_usuario
    UNION ALL
    SELECT 'Preparei Almôndegas ao sugo pela primeira vez e adorei. Receita bem explicada!' AS comentario, @rec_ep_032 AS id_receita, @usr_ep_19 AS id_usuario
    UNION ALL
    SELECT 'Preparei Almôndegas ao sugo para receber amigos e foi um sucesso. Vou guardar a receita!' AS comentario, @rec_ep_032 AS id_receita, @usr_ep_30 AS id_usuario
    UNION ALL
    SELECT 'Carne assada com mostarda ficou uma delícia por aqui. Obrigado pela inspiração!' AS comentario, @rec_ep_033 AS id_receita, @usr_ep_24 AS id_usuario
    UNION ALL
    SELECT 'Receita prática e gostosa! Lombo suíno com laranja já ganhou espaço no meu caderno.' AS comentario, @rec_ep_034 AS id_receita, @usr_ep_29 AS id_usuario
    UNION ALL
    SELECT 'Também preparei Lombo suíno com laranja e gostei bastante. Na próxima vou testar outra combinação!' AS comentario, @rec_ep_034 AS id_receita, @usr_ep_07 AS id_usuario
    UNION ALL
    SELECT 'Fiz Costelinha ao molho barbecue com os ingredientes que tinha em casa e ficou muito bom!' AS comentario, @rec_ep_035 AS id_receita, @usr_ep_34 AS id_usuario
    UNION ALL
    SELECT 'O preparo de Frango ao curry foi mais simples do que eu imaginava. Aprovado!' AS comentario, @rec_ep_036 AS id_receita, @usr_ep_39 AS id_usuario
    UNION ALL
    SELECT 'Boa indicação! Frango ao curry ficou ótimo no jantar e todos pediram mais.' AS comentario, @rec_ep_036 AS id_receita, @usr_ep_33 AS id_usuario
    UNION ALL
    SELECT 'Preparei Picadinho bovino com legumes no fim de semana e ficou excelente. Obrigado por compartilhar!' AS comentario, @rec_ep_037 AS id_receita, @usr_ep_44 AS id_usuario
    UNION ALL
    SELECT 'Testei Kafta assada com ervas hoje e deu super certo. O passo a passo ajudou bastante!' AS comentario, @rec_ep_038 AS id_receita, @usr_ep_49 AS id_usuario
    UNION ALL
    SELECT 'Confirmo: Kafta assada com ervas funciona muito bem. O tempo de preparo foi bem próximo do indicado.' AS comentario, @rec_ep_038 AS id_receita, @usr_ep_10 AS id_usuario
    UNION ALL
    SELECT 'Aqui em casa todo mundo aprovou Filé de frango ao limão. Já entrou para o nosso repertório!' AS comentario, @rec_ep_039 AS id_receita, @usr_ep_05 AS id_usuario
    UNION ALL
    SELECT 'Gostei muito de Rocambole de carne recheado. Ficou saboroso e foi tranquilo de preparar!' AS comentario, @rec_ep_040 AS id_receita, @usr_ep_10 AS id_usuario
    UNION ALL
    SELECT 'Adorei a ideia de Rocambole de carne recheado. Acrescentei um toque de ervas e ficou excelente!' AS comentario, @rec_ep_040 AS id_receita, @usr_ep_36 AS id_usuario
    UNION ALL
    SELECT 'Fiz Tilápia com crosta de ervas para o almoço e fez sucesso. Vou repetir com certeza!' AS comentario, @rec_ep_041 AS id_receita, @usr_ep_15 AS id_usuario
    UNION ALL
    SELECT 'A receita de Salmão ao molho de maracujá ficou ótima. Adaptei só um pouco o tempero e funcionou!' AS comentario, @rec_ep_042 AS id_receita, @usr_ep_20 AS id_usuario
    UNION ALL
    SELECT 'Vim contar que Salmão ao molho de maracujá foi aprovado aqui em casa. Obrigado por publicar!' AS comentario, @rec_ep_042 AS id_receita, @usr_ep_13 AS id_usuario
    UNION ALL
    SELECT 'Salvei Sardinha assada com tomate para fazer novamente. Resultado muito bom!' AS comentario, @rec_ep_043 AS id_receita, @usr_ep_25 AS id_usuario
    UNION ALL
    SELECT 'Preparei Camarão ao alho e óleo pela primeira vez e adorei. Receita bem explicada!' AS comentario, @rec_ep_044 AS id_receita, @usr_ep_30 AS id_usuario
    UNION ALL
    SELECT 'Fiz uma segunda vez e Camarão ao alho e óleo continuou perfeito. Já recomendei para a família!' AS comentario, @rec_ep_044 AS id_receita, @usr_ep_39 AS id_usuario
    UNION ALL
    SELECT 'Bolinho assado de bacalhau ficou uma delícia por aqui. Obrigado pela inspiração!' AS comentario, @rec_ep_045 AS id_receita, @usr_ep_35 AS id_usuario
    UNION ALL
    SELECT 'Receita prática e gostosa! Peixe em papillote com legumes já ganhou espaço no meu caderno.' AS comentario, @rec_ep_046 AS id_receita, @usr_ep_40 AS id_usuario
    UNION ALL
    SELECT 'Que ótima sugestão! Peixe em papillote com legumes ficou muito saboroso e rendeu bem.' AS comentario, @rec_ep_046 AS id_receita, @usr_ep_16 AS id_usuario
    UNION ALL
    SELECT 'Fiz Torta cremosa de atum com os ingredientes que tinha em casa e ficou muito bom!' AS comentario, @rec_ep_047 AS id_receita, @usr_ep_45 AS id_usuario
    UNION ALL
    SELECT 'O preparo de Linguado grelhado com ervas foi mais simples do que eu imaginava. Aprovado!' AS comentario, @rec_ep_048 AS id_receita, @usr_ep_01 AS id_usuario
    UNION ALL
    SELECT 'Preparei Linguado grelhado com ervas para receber amigos e foi um sucesso. Vou guardar a receita!' AS comentario, @rec_ep_048 AS id_receita, @usr_ep_42 AS id_usuario
    UNION ALL
    SELECT 'Preparei Arroz cremoso de camarão no fim de semana e ficou excelente. Obrigado por compartilhar!' AS comentario, @rec_ep_049 AS id_receita, @usr_ep_06 AS id_usuario
    UNION ALL
    SELECT 'Testei Bacalhau ao forno com batatas hoje e deu super certo. O passo a passo ajudou bastante!' AS comentario, @rec_ep_050 AS id_receita, @usr_ep_11 AS id_usuario
    UNION ALL
    SELECT 'Também preparei Bacalhau ao forno com batatas e gostei bastante. Na próxima vou testar outra combinação!' AS comentario, @rec_ep_050 AS id_receita, @usr_ep_19 AS id_usuario
    UNION ALL
    SELECT 'Aqui em casa todo mundo aprovou Salada morna de grão-de-bico. Já entrou para o nosso repertório!' AS comentario, @rec_ep_051 AS id_receita, @usr_ep_16 AS id_usuario
    UNION ALL
    SELECT 'Gostei muito de Tabule de quinoa. Ficou saboroso e foi tranquilo de preparar!' AS comentario, @rec_ep_052 AS id_receita, @usr_ep_21 AS id_usuario
    UNION ALL
    SELECT 'Boa indicação! Tabule de quinoa ficou ótimo no jantar e todos pediram mais.' AS comentario, @rec_ep_052 AS id_receita, @usr_ep_45 AS id_usuario
    UNION ALL
    SELECT 'Fiz Legumes assados com páprica para o almoço e fez sucesso. Vou repetir com certeza!' AS comentario, @rec_ep_053 AS id_receita, @usr_ep_26 AS id_usuario
    UNION ALL
    SELECT 'A receita de Curry de grão-de-bico ficou ótima. Adaptei só um pouco o tempero e funcionou!' AS comentario, @rec_ep_054 AS id_receita, @usr_ep_31 AS id_usuario
    UNION ALL
    SELECT 'Confirmo: Curry de grão-de-bico funciona muito bem. O tempo de preparo foi bem próximo do indicado.' AS comentario, @rec_ep_054 AS id_receita, @usr_ep_22 AS id_usuario
    UNION ALL
    SELECT 'Salvei Hambúrguer de lentilha para fazer novamente. Resultado muito bom!' AS comentario, @rec_ep_055 AS id_receita, @usr_ep_36 AS id_usuario
    UNION ALL
    SELECT 'Preparei Torta de palmito pela primeira vez e adorei. Receita bem explicada!' AS comentario, @rec_ep_056 AS id_receita, @usr_ep_41 AS id_usuario
    UNION ALL
    SELECT 'Adorei a ideia de Torta de palmito. Acrescentei um toque de ervas e ficou excelente!' AS comentario, @rec_ep_056 AS id_receita, @usr_ep_48 AS id_usuario
    UNION ALL
    SELECT 'Berinjela à parmegiana ficou uma delícia por aqui. Obrigado pela inspiração!' AS comentario, @rec_ep_057 AS id_receita, @usr_ep_46 AS id_usuario
    UNION ALL
    SELECT 'Receita prática e gostosa! Ratatouille de forno já ganhou espaço no meu caderno.' AS comentario, @rec_ep_058 AS id_receita, @usr_ep_02 AS id_usuario
    UNION ALL
    SELECT 'Vim contar que Ratatouille de forno foi aprovado aqui em casa. Obrigado por publicar!' AS comentario, @rec_ep_058 AS id_receita, @usr_ep_25 AS id_usuario
    UNION ALL
    SELECT 'Fiz Falafel assado com os ingredientes que tinha em casa e ficou muito bom!' AS comentario, @rec_ep_059 AS id_receita, @usr_ep_07 AS id_usuario
    UNION ALL
    SELECT 'O preparo de Escondidinho de cogumelos foi mais simples do que eu imaginava. Aprovado!' AS comentario, @rec_ep_060 AS id_receita, @usr_ep_12 AS id_usuario
    UNION ALL
    SELECT 'Fiz uma segunda vez e Escondidinho de cogumelos continuou perfeito. Já recomendei para a família!' AS comentario, @rec_ep_060 AS id_receita, @usr_ep_02 AS id_usuario
    UNION ALL
    SELECT 'Preparei Salada tropical com frango no fim de semana e ficou excelente. Obrigado por compartilhar!' AS comentario, @rec_ep_061 AS id_receita, @usr_ep_17 AS id_usuario
    UNION ALL
    SELECT 'Testei Caesar vegetariana hoje e deu super certo. O passo a passo ajudou bastante!' AS comentario, @rec_ep_062 AS id_receita, @usr_ep_22 AS id_usuario
    UNION ALL
    SELECT 'Que ótima sugestão! Caesar vegetariana ficou muito saboroso e rendeu bem.' AS comentario, @rec_ep_062 AS id_receita, @usr_ep_28 AS id_usuario
    UNION ALL
    SELECT 'Aqui em casa todo mundo aprovou Salada de macarrão colorida. Já entrou para o nosso repertório!' AS comentario, @rec_ep_063 AS id_receita, @usr_ep_27 AS id_usuario
    UNION ALL
    SELECT 'Gostei muito de Salada de beterraba e laranja. Ficou saboroso e foi tranquilo de preparar!' AS comentario, @rec_ep_064 AS id_receita, @usr_ep_32 AS id_usuario
    UNION ALL
    SELECT 'Preparei Salada de beterraba e laranja para receber amigos e foi um sucesso. Vou guardar a receita!' AS comentario, @rec_ep_064 AS id_receita, @usr_ep_05 AS id_usuario
    UNION ALL
    SELECT 'Fiz Vinagrete de feijão-fradinho para o almoço e fez sucesso. Vou repetir com certeza!' AS comentario, @rec_ep_065 AS id_receita, @usr_ep_37 AS id_usuario
    UNION ALL
    SELECT 'A receita de Salada de folhas com manga ficou ótima. Adaptei só um pouco o tempero e funcionou!' AS comentario, @rec_ep_066 AS id_receita, @usr_ep_42 AS id_usuario
    UNION ALL
    SELECT 'Também preparei Salada de folhas com manga e gostei bastante. Na próxima vou testar outra combinação!' AS comentario, @rec_ep_066 AS id_receita, @usr_ep_31 AS id_usuario
    UNION ALL
    SELECT 'Salvei Salada de batata e ervas para fazer novamente. Resultado muito bom!' AS comentario, @rec_ep_067 AS id_receita, @usr_ep_47 AS id_usuario
    UNION ALL
    SELECT 'Preparei Salada de quinoa e legumes pela primeira vez e adorei. Receita bem explicada!' AS comentario, @rec_ep_068 AS id_receita, @usr_ep_03 AS id_usuario
    UNION ALL
    SELECT 'Boa indicação! Salada de quinoa e legumes ficou ótimo no jantar e todos pediram mais.' AS comentario, @rec_ep_068 AS id_receita, @usr_ep_08 AS id_usuario
    UNION ALL
    SELECT 'Salada de repolho crocante ficou uma delícia por aqui. Obrigado pela inspiração!' AS comentario, @rec_ep_069 AS id_receita, @usr_ep_08 AS id_usuario
    UNION ALL
    SELECT 'Receita prática e gostosa! Salada de pepino com iogurte já ganhou espaço no meu caderno.' AS comentario, @rec_ep_070 AS id_receita, @usr_ep_13 AS id_usuario
    UNION ALL
    SELECT 'Confirmo: Salada de pepino com iogurte funciona muito bem. O tempo de preparo foi bem próximo do indicado.' AS comentario, @rec_ep_070 AS id_receita, @usr_ep_34 AS id_usuario
    UNION ALL
    SELECT 'Fiz Sopa de abóbora e gengibre com os ingredientes que tinha em casa e ficou muito bom!' AS comentario, @rec_ep_071 AS id_receita, @usr_ep_18 AS id_usuario
    UNION ALL
    SELECT 'O preparo de Caldo de mandioca foi mais simples do que eu imaginava. Aprovado!' AS comentario, @rec_ep_072 AS id_receita, @usr_ep_30 AS id_usuario
    UNION ALL
    SELECT 'Adorei a ideia de Caldo de mandioca. Acrescentei um toque de ervas e ficou excelente!' AS comentario, @rec_ep_072 AS id_receita, @usr_ep_11 AS id_usuario
    UNION ALL
    SELECT 'Preparei Creme de milho no fim de semana e ficou excelente. Obrigado por compartilhar!' AS comentario, @rec_ep_073 AS id_receita, @usr_ep_28 AS id_usuario
    UNION ALL
    SELECT 'Testei Sopa de lentilha hoje e deu super certo. O passo a passo ajudou bastante!' AS comentario, @rec_ep_074 AS id_receita, @usr_ep_33 AS id_usuario
    UNION ALL
    SELECT 'Vim contar que Sopa de lentilha foi aprovado aqui em casa. Obrigado por publicar!' AS comentario, @rec_ep_074 AS id_receita, @usr_ep_37 AS id_usuario
    UNION ALL
    SELECT 'Aqui em casa todo mundo aprovou Minestrone caseiro. Já entrou para o nosso repertório!' AS comentario, @rec_ep_075 AS id_receita, @usr_ep_38 AS id_usuario
    UNION ALL
    SELECT 'Gostei muito de Caldo de feijão. Ficou saboroso e foi tranquilo de preparar!' AS comentario, @rec_ep_076 AS id_receita, @usr_ep_43 AS id_usuario
    UNION ALL
    SELECT 'Fiz uma segunda vez e Caldo de feijão continuou perfeito. Já recomendei para a família!' AS comentario, @rec_ep_076 AS id_receita, @usr_ep_14 AS id_usuario
    UNION ALL
    SELECT 'Fiz Canja de galinha para o almoço e fez sucesso. Vou repetir com certeza!' AS comentario, @rec_ep_077 AS id_receita, @usr_ep_48 AS id_usuario
    UNION ALL
    SELECT 'A receita de Creme de ervilha ficou ótima. Adaptei só um pouco o tempero e funcionou!' AS comentario, @rec_ep_078 AS id_receita, @usr_ep_04 AS id_usuario
    UNION ALL
    SELECT 'Que ótima sugestão! Creme de ervilha ficou muito saboroso e rendeu bem.' AS comentario, @rec_ep_078 AS id_receita, @usr_ep_40 AS id_usuario
    UNION ALL
    SELECT 'Salvei Sopa de tomate assado para fazer novamente. Resultado muito bom!' AS comentario, @rec_ep_079 AS id_receita, @usr_ep_09 AS id_usuario
    UNION ALL
    SELECT 'Preparei Sopa de cebola gratinada pela primeira vez e adorei. Receita bem explicada!' AS comentario, @rec_ep_080 AS id_receita, @usr_ep_14 AS id_usuario
    UNION ALL
    SELECT 'Preparei Sopa de cebola gratinada para receber amigos e foi um sucesso. Vou guardar a receita!' AS comentario, @rec_ep_080 AS id_receita, @usr_ep_17 AS id_usuario
    UNION ALL
    SELECT 'Pão caseiro de ervas ficou uma delícia por aqui. Obrigado pela inspiração!' AS comentario, @rec_ep_081 AS id_receita, @usr_ep_19 AS id_usuario
    UNION ALL
    SELECT 'Receita prática e gostosa! Focaccia de alecrim já ganhou espaço no meu caderno.' AS comentario, @rec_ep_082 AS id_receita, @usr_ep_24 AS id_usuario
    UNION ALL
    SELECT 'Também preparei Focaccia de alecrim e gostei bastante. Na próxima vou testar outra combinação!' AS comentario, @rec_ep_082 AS id_receita, @usr_ep_43 AS id_usuario
    UNION ALL
    SELECT 'Fiz Empada de frango com os ingredientes que tinha em casa e ficou muito bom!' AS comentario, @rec_ep_083 AS id_receita, @usr_ep_29 AS id_usuario
    UNION ALL
    SELECT 'O preparo de Pastel assado de ricota foi mais simples do que eu imaginava. Aprovado!' AS comentario, @rec_ep_084 AS id_receita, @usr_ep_34 AS id_usuario
    UNION ALL
    SELECT 'Boa indicação! Pastel assado de ricota ficou ótimo no jantar e todos pediram mais.' AS comentario, @rec_ep_084 AS id_receita, @usr_ep_20 AS id_usuario
    UNION ALL
    SELECT 'Preparei Bolinho de arroz assado no fim de semana e ficou excelente. Obrigado por compartilhar!' AS comentario, @rec_ep_085 AS id_receita, @usr_ep_39 AS id_usuario
    UNION ALL
    SELECT 'Testei Croquete de milho hoje e deu super certo. O passo a passo ajudou bastante!' AS comentario, @rec_ep_086 AS id_receita, @usr_ep_44 AS id_usuario
    UNION ALL
    SELECT 'Confirmo: Croquete de milho funciona muito bem. O tempo de preparo foi bem próximo do indicado.' AS comentario, @rec_ep_086 AS id_receita, @usr_ep_46 AS id_usuario
    UNION ALL
    SELECT 'Aqui em casa todo mundo aprovou Bruschetta de tomate. Já entrou para o nosso repertório!' AS comentario, @rec_ep_087 AS id_receita, @usr_ep_49 AS id_usuario
    UNION ALL
    SELECT 'Gostei muito de Dadinho de tapioca. Ficou saboroso e foi tranquilo de preparar!' AS comentario, @rec_ep_088 AS id_receita, @usr_ep_05 AS id_usuario
    UNION ALL
    SELECT 'Adorei a ideia de Dadinho de tapioca. Acrescentei um toque de ervas e ficou excelente!' AS comentario, @rec_ep_088 AS id_receita, @usr_ep_23 AS id_usuario
    UNION ALL
    SELECT 'Fiz Esfiha de carne para o almoço e fez sucesso. Vou repetir com certeza!' AS comentario, @rec_ep_089 AS id_receita, @usr_ep_10 AS id_usuario
    UNION ALL
    SELECT 'A receita de Pão de batata recheado ficou ótima. Adaptei só um pouco o tempero e funcionou!' AS comentario, @rec_ep_090 AS id_receita, @usr_ep_15 AS id_usuario
    UNION ALL
    SELECT 'Vim contar que Pão de batata recheado foi aprovado aqui em casa. Obrigado por publicar!' AS comentario, @rec_ep_090 AS id_receita, @usr_ep_49 AS id_usuario
    UNION ALL
    SELECT 'Salvei Bolo de cenoura com cacau para fazer novamente. Resultado muito bom!' AS comentario, @rec_ep_091 AS id_receita, @usr_ep_20 AS id_usuario
    UNION ALL
    SELECT 'Preparei Brownie de chocolate amargo pela primeira vez e adorei. Receita bem explicada!' AS comentario, @rec_ep_092 AS id_receita, @usr_ep_25 AS id_usuario
    UNION ALL
    SELECT 'Fiz uma segunda vez e Brownie de chocolate amargo continuou perfeito. Já recomendei para a família!' AS comentario, @rec_ep_092 AS id_receita, @usr_ep_26 AS id_usuario
    UNION ALL
    SELECT 'Pudim de leite ficou uma delícia por aqui. Obrigado pela inspiração!' AS comentario, @rec_ep_093 AS id_receita, @usr_ep_30 AS id_usuario
    UNION ALL
    SELECT 'Receita prática e gostosa! Cheesecake com goiabada já ganhou espaço no meu caderno.' AS comentario, @rec_ep_094 AS id_receita, @usr_ep_35 AS id_usuario
    UNION ALL
    SELECT 'Que ótima sugestão! Cheesecake com goiabada ficou muito saboroso e rendeu bem.' AS comentario, @rec_ep_094 AS id_receita, @usr_ep_03 AS id_usuario
    UNION ALL
    SELECT 'Fiz Cookies de chocolate com os ingredientes que tinha em casa e ficou muito bom!' AS comentario, @rec_ep_095 AS id_receita, @usr_ep_40 AS id_usuario
    UNION ALL
    SELECT 'O preparo de Crumble de maçã e canela foi mais simples do que eu imaginava. Aprovado!' AS comentario, @rec_ep_096 AS id_receita, @usr_ep_45 AS id_usuario
    UNION ALL
    SELECT 'Preparei Crumble de maçã e canela para receber amigos e foi um sucesso. Vou guardar a receita!' AS comentario, @rec_ep_096 AS id_receita, @usr_ep_29 AS id_usuario
    UNION ALL
    SELECT 'Preparei Arroz-doce cremoso no fim de semana e ficou excelente. Obrigado por compartilhar!' AS comentario, @rec_ep_097 AS id_receita, @usr_ep_01 AS id_usuario
    UNION ALL
    SELECT 'Testei Cocada de forno hoje e deu super certo. O passo a passo ajudou bastante!' AS comentario, @rec_ep_098 AS id_receita, @usr_ep_06 AS id_usuario
    UNION ALL
    SELECT 'Também preparei Cocada de forno e gostei bastante. Na próxima vou testar outra combinação!' AS comentario, @rec_ep_098 AS id_receita, @usr_ep_13 AS id_usuario
    UNION ALL
    SELECT 'Aqui em casa todo mundo aprovou Mousse de maracujá. Já entrou para o nosso repertório!' AS comentario, @rec_ep_099 AS id_receita, @usr_ep_11 AS id_usuario
) AS novos
WHERE NOT EXISTS (
    SELECT 1
    FROM tbl_comentario existente
    WHERE existente.id_receita = novos.id_receita
      AND existente.id_usuario = novos.id_usuario
      AND existente.comentario = novos.comentario
);

-- 4. Relacionamentos adicionais: receitas associadas a comunidades compativeis.
-- A restricao UNIQUE (id_comunidade, id_receita) impede vinculos duplicados.
INSERT IGNORE INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES
(@com_ep_01, @rec_ep_001),
(@com_ep_01, @rec_ep_002),
(@com_ep_01, @rec_ep_003),
(@com_ep_01, @rec_ep_004),
(@com_ep_01, @rec_ep_005),
(@com_ep_01, @rec_ep_006),
(@com_ep_01, @rec_ep_007),
(@com_ep_01, @rec_ep_008),
(@com_ep_01, @rec_ep_009),
(@com_ep_01, @rec_ep_010),
(@com_ep_02, @rec_ep_005),
(@com_ep_02, @rec_ep_011),
(@com_ep_02, @rec_ep_012),
(@com_ep_02, @rec_ep_013),
(@com_ep_02, @rec_ep_014),
(@com_ep_02, @rec_ep_015),
(@com_ep_02, @rec_ep_016),
(@com_ep_02, @rec_ep_017),
(@com_ep_02, @rec_ep_018),
(@com_ep_02, @rec_ep_019),
(@com_ep_02, @rec_ep_020),
(@com_ep_02, @rec_ep_026),
(@com_ep_02, @rec_ep_072),
(@com_ep_02, @rec_ep_076),
(@com_ep_02, @rec_ep_077),
(@com_ep_03, @rec_ep_020),
(@com_ep_03, @rec_ep_021),
(@com_ep_03, @rec_ep_022),
(@com_ep_03, @rec_ep_023),
(@com_ep_03, @rec_ep_024),
(@com_ep_03, @rec_ep_025),
(@com_ep_03, @rec_ep_026),
(@com_ep_03, @rec_ep_027),
(@com_ep_03, @rec_ep_028),
(@com_ep_03, @rec_ep_029),
(@com_ep_03, @rec_ep_030),
(@com_ep_03, @rec_ep_063),
(@com_ep_04, @rec_ep_091),
(@com_ep_04, @rec_ep_092),
(@com_ep_04, @rec_ep_093),
(@com_ep_04, @rec_ep_094),
(@com_ep_04, @rec_ep_095),
(@com_ep_04, @rec_ep_096),
(@com_ep_04, @rec_ep_097),
(@com_ep_04, @rec_ep_098),
(@com_ep_04, @rec_ep_099),
(@com_ep_05, @rec_ep_051),
(@com_ep_05, @rec_ep_052),
(@com_ep_05, @rec_ep_053),
(@com_ep_05, @rec_ep_054),
(@com_ep_05, @rec_ep_055),
(@com_ep_05, @rec_ep_056),
(@com_ep_05, @rec_ep_057),
(@com_ep_05, @rec_ep_058),
(@com_ep_05, @rec_ep_059),
(@com_ep_05, @rec_ep_060),
(@com_ep_06, @rec_ep_001),
(@com_ep_06, @rec_ep_002),
(@com_ep_06, @rec_ep_003),
(@com_ep_06, @rec_ep_004),
(@com_ep_06, @rec_ep_005),
(@com_ep_06, @rec_ep_006),
(@com_ep_06, @rec_ep_007),
(@com_ep_06, @rec_ep_008),
(@com_ep_06, @rec_ep_009),
(@com_ep_06, @rec_ep_010),
(@com_ep_06, @rec_ep_061),
(@com_ep_06, @rec_ep_062),
(@com_ep_06, @rec_ep_063),
(@com_ep_06, @rec_ep_064),
(@com_ep_06, @rec_ep_065),
(@com_ep_06, @rec_ep_066),
(@com_ep_06, @rec_ep_067),
(@com_ep_06, @rec_ep_068),
(@com_ep_06, @rec_ep_069),
(@com_ep_06, @rec_ep_070),
(@com_ep_07, @rec_ep_006),
(@com_ep_07, @rec_ep_081),
(@com_ep_07, @rec_ep_082),
(@com_ep_07, @rec_ep_083),
(@com_ep_07, @rec_ep_084),
(@com_ep_07, @rec_ep_085),
(@com_ep_07, @rec_ep_086),
(@com_ep_07, @rec_ep_087),
(@com_ep_07, @rec_ep_088),
(@com_ep_07, @rec_ep_089),
(@com_ep_07, @rec_ep_090),
(@com_ep_08, @rec_ep_014),
(@com_ep_08, @rec_ep_041),
(@com_ep_08, @rec_ep_042),
(@com_ep_08, @rec_ep_043),
(@com_ep_08, @rec_ep_044),
(@com_ep_08, @rec_ep_045),
(@com_ep_08, @rec_ep_046),
(@com_ep_08, @rec_ep_047),
(@com_ep_08, @rec_ep_048),
(@com_ep_08, @rec_ep_049),
(@com_ep_08, @rec_ep_050),
(@com_ep_09, @rec_ep_071),
(@com_ep_09, @rec_ep_072),
(@com_ep_09, @rec_ep_073),
(@com_ep_09, @rec_ep_074),
(@com_ep_09, @rec_ep_075),
(@com_ep_09, @rec_ep_076),
(@com_ep_09, @rec_ep_077),
(@com_ep_09, @rec_ep_078),
(@com_ep_09, @rec_ep_079),
(@com_ep_09, @rec_ep_080),
(@com_ep_10, @rec_ep_051),
(@com_ep_10, @rec_ep_052),
(@com_ep_10, @rec_ep_053),
(@com_ep_10, @rec_ep_054),
(@com_ep_10, @rec_ep_055),
(@com_ep_10, @rec_ep_056),
(@com_ep_10, @rec_ep_057),
(@com_ep_10, @rec_ep_058),
(@com_ep_10, @rec_ep_059),
(@com_ep_10, @rec_ep_060),
(@com_ep_10, @rec_ep_061),
(@com_ep_10, @rec_ep_062),
(@com_ep_10, @rec_ep_063),
(@com_ep_10, @rec_ep_064),
(@com_ep_10, @rec_ep_065),
(@com_ep_10, @rec_ep_066),
(@com_ep_10, @rec_ep_067),
(@com_ep_10, @rec_ep_068),
(@com_ep_10, @rec_ep_069),
(@com_ep_10, @rec_ep_070),
(@com_ep_11, @rec_ep_011),
(@com_ep_11, @rec_ep_018),
(@com_ep_11, @rec_ep_031),
(@com_ep_11, @rec_ep_032),
(@com_ep_11, @rec_ep_033),
(@com_ep_11, @rec_ep_034),
(@com_ep_11, @rec_ep_035),
(@com_ep_11, @rec_ep_036),
(@com_ep_11, @rec_ep_037),
(@com_ep_11, @rec_ep_038),
(@com_ep_11, @rec_ep_039),
(@com_ep_11, @rec_ep_040),
(@com_ep_12, @rec_ep_006),
(@com_ep_12, @rec_ep_009),
(@com_ep_12, @rec_ep_030),
(@com_ep_12, @rec_ep_045),
(@com_ep_12, @rec_ep_081),
(@com_ep_12, @rec_ep_082),
(@com_ep_12, @rec_ep_083),
(@com_ep_12, @rec_ep_084),
(@com_ep_12, @rec_ep_085),
(@com_ep_12, @rec_ep_086),
(@com_ep_12, @rec_ep_087),
(@com_ep_12, @rec_ep_088),
(@com_ep_12, @rec_ep_089),
(@com_ep_12, @rec_ep_090),
(@com_ep_13, @rec_ep_025),
(@com_ep_13, @rec_ep_031),
(@com_ep_13, @rec_ep_036),
(@com_ep_13, @rec_ep_038),
(@com_ep_13, @rec_ep_042),
(@com_ep_13, @rec_ep_054),
(@com_ep_13, @rec_ep_058),
(@com_ep_13, @rec_ep_082),
(@com_ep_13, @rec_ep_087),
(@com_ep_14, @rec_ep_001),
(@com_ep_14, @rec_ep_002),
(@com_ep_14, @rec_ep_005),
(@com_ep_14, @rec_ep_007),
(@com_ep_14, @rec_ep_008),
(@com_ep_14, @rec_ep_016),
(@com_ep_14, @rec_ep_017),
(@com_ep_14, @rec_ep_018),
(@com_ep_14, @rec_ep_021),
(@com_ep_14, @rec_ep_026),
(@com_ep_14, @rec_ep_028),
(@com_ep_14, @rec_ep_051),
(@com_ep_14, @rec_ep_053),
(@com_ep_14, @rec_ep_055),
(@com_ep_14, @rec_ep_056),
(@com_ep_14, @rec_ep_058),
(@com_ep_14, @rec_ep_065),
(@com_ep_14, @rec_ep_072),
(@com_ep_14, @rec_ep_073),
(@com_ep_14, @rec_ep_074),
(@com_ep_14, @rec_ep_076),
(@com_ep_14, @rec_ep_078),
(@com_ep_14, @rec_ep_085),
(@com_ep_15, @rec_ep_011),
(@com_ep_15, @rec_ep_012),
(@com_ep_15, @rec_ep_013),
(@com_ep_15, @rec_ep_014),
(@com_ep_15, @rec_ep_015),
(@com_ep_15, @rec_ep_016),
(@com_ep_15, @rec_ep_017),
(@com_ep_15, @rec_ep_018),
(@com_ep_15, @rec_ep_019),
(@com_ep_15, @rec_ep_020),
(@com_ep_15, @rec_ep_051),
(@com_ep_15, @rec_ep_053),
(@com_ep_15, @rec_ep_055),
(@com_ep_15, @rec_ep_056),
(@com_ep_15, @rec_ep_057),
(@com_ep_15, @rec_ep_058),
(@com_ep_15, @rec_ep_059),
(@com_ep_15, @rec_ep_060),
(@com_ep_15, @rec_ep_071),
(@com_ep_15, @rec_ep_072),
(@com_ep_15, @rec_ep_076),
(@com_ep_15, @rec_ep_077),
(@com_ep_16, @rec_ep_004),
(@com_ep_16, @rec_ep_008),
(@com_ep_16, @rec_ep_091),
(@com_ep_16, @rec_ep_094),
(@com_ep_16, @rec_ep_096),
(@com_ep_16, @rec_ep_099),
(@com_ep_17, @rec_ep_051),
(@com_ep_17, @rec_ep_052),
(@com_ep_17, @rec_ep_053),
(@com_ep_17, @rec_ep_054),
(@com_ep_17, @rec_ep_055),
(@com_ep_17, @rec_ep_056),
(@com_ep_17, @rec_ep_057),
(@com_ep_17, @rec_ep_058),
(@com_ep_17, @rec_ep_059),
(@com_ep_17, @rec_ep_060),
(@com_ep_18, @rec_ep_005),
(@com_ep_18, @rec_ep_016),
(@com_ep_18, @rec_ep_017),
(@com_ep_18, @rec_ep_024),
(@com_ep_18, @rec_ep_026),
(@com_ep_18, @rec_ep_049),
(@com_ep_18, @rec_ep_051),
(@com_ep_18, @rec_ep_052),
(@com_ep_18, @rec_ep_065),
(@com_ep_18, @rec_ep_068),
(@com_ep_18, @rec_ep_076),
(@com_ep_18, @rec_ep_085),
(@com_ep_18, @rec_ep_097),
(@com_ep_19, @rec_ep_038),
(@com_ep_19, @rec_ep_041),
(@com_ep_19, @rec_ep_046),
(@com_ep_19, @rec_ep_048),
(@com_ep_19, @rec_ep_053),
(@com_ep_19, @rec_ep_058),
(@com_ep_19, @rec_ep_066),
(@com_ep_19, @rec_ep_081),
(@com_ep_19, @rec_ep_082),
(@com_ep_20, @rec_ep_012),
(@com_ep_20, @rec_ep_013),
(@com_ep_20, @rec_ep_015),
(@com_ep_20, @rec_ep_017),
(@com_ep_20, @rec_ep_020),
(@com_ep_20, @rec_ep_024),
(@com_ep_20, @rec_ep_026),
(@com_ep_20, @rec_ep_037),
(@com_ep_20, @rec_ep_049),
(@com_ep_20, @rec_ep_054),
(@com_ep_20, @rec_ep_071),
(@com_ep_20, @rec_ep_072),
(@com_ep_20, @rec_ep_073),
(@com_ep_20, @rec_ep_074),
(@com_ep_20, @rec_ep_075),
(@com_ep_20, @rec_ep_076),
(@com_ep_20, @rec_ep_077),
(@com_ep_20, @rec_ep_078),
(@com_ep_20, @rec_ep_079),
(@com_ep_20, @rec_ep_080),
(@com_ep_21, @rec_ep_006),
(@com_ep_21, @rec_ep_030),
(@com_ep_21, @rec_ep_045),
(@com_ep_21, @rec_ep_083),
(@com_ep_21, @rec_ep_084),
(@com_ep_21, @rec_ep_085),
(@com_ep_21, @rec_ep_086),
(@com_ep_21, @rec_ep_087),
(@com_ep_21, @rec_ep_088),
(@com_ep_21, @rec_ep_089),
(@com_ep_21, @rec_ep_090),
(@com_ep_22, @rec_ep_004),
(@com_ep_22, @rec_ep_008),
(@com_ep_22, @rec_ep_009),
(@com_ep_22, @rec_ep_039),
(@com_ep_22, @rec_ep_041),
(@com_ep_22, @rec_ep_046),
(@com_ep_22, @rec_ep_051),
(@com_ep_22, @rec_ep_052),
(@com_ep_22, @rec_ep_053),
(@com_ep_22, @rec_ep_057),
(@com_ep_22, @rec_ep_058),
(@com_ep_22, @rec_ep_061),
(@com_ep_22, @rec_ep_062),
(@com_ep_22, @rec_ep_063),
(@com_ep_22, @rec_ep_064),
(@com_ep_22, @rec_ep_065),
(@com_ep_22, @rec_ep_066),
(@com_ep_22, @rec_ep_067),
(@com_ep_22, @rec_ep_068),
(@com_ep_22, @rec_ep_069),
(@com_ep_22, @rec_ep_070),
(@com_ep_23, @rec_ep_091),
(@com_ep_23, @rec_ep_092),
(@com_ep_23, @rec_ep_093),
(@com_ep_23, @rec_ep_094),
(@com_ep_23, @rec_ep_095),
(@com_ep_23, @rec_ep_096),
(@com_ep_23, @rec_ep_097),
(@com_ep_23, @rec_ep_098),
(@com_ep_23, @rec_ep_099),
(@com_ep_24, @rec_ep_011),
(@com_ep_24, @rec_ep_012),
(@com_ep_24, @rec_ep_013),
(@com_ep_24, @rec_ep_015),
(@com_ep_24, @rec_ep_018),
(@com_ep_24, @rec_ep_019),
(@com_ep_24, @rec_ep_031),
(@com_ep_24, @rec_ep_032),
(@com_ep_24, @rec_ep_033),
(@com_ep_24, @rec_ep_034),
(@com_ep_24, @rec_ep_035),
(@com_ep_24, @rec_ep_036),
(@com_ep_24, @rec_ep_037),
(@com_ep_24, @rec_ep_038),
(@com_ep_24, @rec_ep_039),
(@com_ep_24, @rec_ep_040),
(@com_ep_25, @rec_ep_014),
(@com_ep_25, @rec_ep_020),
(@com_ep_25, @rec_ep_022),
(@com_ep_25, @rec_ep_024),
(@com_ep_25, @rec_ep_038),
(@com_ep_25, @rec_ep_041),
(@com_ep_25, @rec_ep_042),
(@com_ep_25, @rec_ep_043),
(@com_ep_25, @rec_ep_044),
(@com_ep_25, @rec_ep_045),
(@com_ep_25, @rec_ep_046),
(@com_ep_25, @rec_ep_047),
(@com_ep_25, @rec_ep_048),
(@com_ep_25, @rec_ep_049),
(@com_ep_25, @rec_ep_050),
(@com_ep_25, @rec_ep_052),
(@com_ep_25, @rec_ep_058),
(@com_ep_25, @rec_ep_082),
(@com_ep_25, @rec_ep_087),
(@com_ep_26, @rec_ep_025),
(@com_ep_26, @rec_ep_031),
(@com_ep_26, @rec_ep_036),
(@com_ep_27, @rec_ep_001),
(@com_ep_27, @rec_ep_002),
(@com_ep_27, @rec_ep_003),
(@com_ep_27, @rec_ep_004),
(@com_ep_27, @rec_ep_005),
(@com_ep_27, @rec_ep_006),
(@com_ep_27, @rec_ep_007),
(@com_ep_27, @rec_ep_008),
(@com_ep_27, @rec_ep_009),
(@com_ep_27, @rec_ep_010),
(@com_ep_27, @rec_ep_091),
(@com_ep_27, @rec_ep_092),
(@com_ep_27, @rec_ep_093),
(@com_ep_27, @rec_ep_094),
(@com_ep_27, @rec_ep_095),
(@com_ep_27, @rec_ep_096),
(@com_ep_27, @rec_ep_097),
(@com_ep_27, @rec_ep_098),
(@com_ep_27, @rec_ep_099),
(@com_ep_28, @rec_ep_021),
(@com_ep_28, @rec_ep_022),
(@com_ep_28, @rec_ep_023),
(@com_ep_28, @rec_ep_024),
(@com_ep_28, @rec_ep_025),
(@com_ep_28, @rec_ep_026),
(@com_ep_28, @rec_ep_027),
(@com_ep_28, @rec_ep_028),
(@com_ep_28, @rec_ep_029),
(@com_ep_28, @rec_ep_030),
(@com_ep_28, @rec_ep_047),
(@com_ep_28, @rec_ep_056),
(@com_ep_28, @rec_ep_083),
(@com_ep_28, @rec_ep_084),
(@com_ep_28, @rec_ep_089),
(@com_ep_28, @rec_ep_090),
(@com_ep_29, @rec_ep_003),
(@com_ep_29, @rec_ep_005),
(@com_ep_29, @rec_ep_017),
(@com_ep_29, @rec_ep_018),
(@com_ep_29, @rec_ep_026),
(@com_ep_29, @rec_ep_030),
(@com_ep_29, @rec_ep_053),
(@com_ep_29, @rec_ep_063),
(@com_ep_29, @rec_ep_065),
(@com_ep_29, @rec_ep_067),
(@com_ep_29, @rec_ep_069),
(@com_ep_29, @rec_ep_085),
(@com_ep_29, @rec_ep_097);

-- A receita de rocambole tambem se relaciona com a comunidade de cozinha familiar.
INSERT IGNORE INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES
(@com_ep_15, @rec_ep_040);

COMMIT;

-- ============================================================================
-- CONSULTAS DE VALIDACAO DAS INTERACOES ADICIONADAS
-- ============================================================================
SELECT 'CURTIDAS DOS NOVOS USUARIOS' AS verificacao, COUNT(*) AS total
FROM tbl_curtida c
INNER JOIN tbl_usuario u ON u.id = c.id_usuario
WHERE u.username LIKE 'ep_usuario_%';

SELECT 'COMENTARIOS DOS NOVOS USUARIOS NAS NOVAS RECEITAS' AS verificacao, COUNT(*) AS total
FROM tbl_comentario c
INNER JOIN tbl_usuario u ON u.id = c.id_usuario
INNER JOIN tbl_receita r ON r.id = c.id_receita
WHERE u.username LIKE 'ep_usuario_%' AND r.id_usuario IN (SELECT id FROM tbl_usuario WHERE username LIKE 'ep_usuario_%');

SELECT 'PARTICIPACOES NAS 29 COMUNIDADES' AS verificacao, COUNT(*) AS total
FROM tbl_comunidade_usuario cu
INNER JOIN tbl_comunidade c ON c.id = cu.id_comunidade
WHERE cu.id_comunidade IN (@com_ep_01, @com_ep_02, @com_ep_03, @com_ep_04, @com_ep_05, @com_ep_06, @com_ep_07, @com_ep_08, @com_ep_09, @com_ep_10, @com_ep_11, @com_ep_12, @com_ep_13, @com_ep_14, @com_ep_15, @com_ep_16, @com_ep_17, @com_ep_18, @com_ep_19, @com_ep_20, @com_ep_21, @com_ep_22, @com_ep_23, @com_ep_24, @com_ep_25, @com_ep_26, @com_ep_27, @com_ep_28, @com_ep_29);

SELECT 'RECEITAS RELACIONADAS A COMUNIDADES' AS verificacao, COUNT(*) AS total
FROM tbl_comunidade_receita cr
INNER JOIN tbl_receita r ON r.id = cr.id_receita
WHERE r.id_usuario IN (SELECT id FROM tbl_usuario WHERE username LIKE 'ep_usuario_%');

SELECT 'RECEITAS COM PELO MENOS UMA CURTIDA' AS verificacao, COUNT(DISTINCT c.id_receita) AS total
FROM tbl_curtida c
INNER JOIN tbl_usuario u ON u.id = c.id_usuario
WHERE u.username LIKE 'ep_usuario_%' AND c.id_receita IN (@rec_ep_001, @rec_ep_002, @rec_ep_003, @rec_ep_004, @rec_ep_005, @rec_ep_006, @rec_ep_007, @rec_ep_008, @rec_ep_009, @rec_ep_010, @rec_ep_011, @rec_ep_012, @rec_ep_013, @rec_ep_014, @rec_ep_015, @rec_ep_016, @rec_ep_017, @rec_ep_018, @rec_ep_019, @rec_ep_020, @rec_ep_021, @rec_ep_022, @rec_ep_023, @rec_ep_024, @rec_ep_025, @rec_ep_026, @rec_ep_027, @rec_ep_028, @rec_ep_029, @rec_ep_030, @rec_ep_031, @rec_ep_032, @rec_ep_033, @rec_ep_034, @rec_ep_035, @rec_ep_036, @rec_ep_037, @rec_ep_038, @rec_ep_039, @rec_ep_040, @rec_ep_041, @rec_ep_042, @rec_ep_043, @rec_ep_044, @rec_ep_045, @rec_ep_046, @rec_ep_047, @rec_ep_048, @rec_ep_049, @rec_ep_050, @rec_ep_051, @rec_ep_052, @rec_ep_053, @rec_ep_054, @rec_ep_055, @rec_ep_056, @rec_ep_057, @rec_ep_058, @rec_ep_059, @rec_ep_060, @rec_ep_061, @rec_ep_062, @rec_ep_063, @rec_ep_064, @rec_ep_065, @rec_ep_066, @rec_ep_067, @rec_ep_068, @rec_ep_069, @rec_ep_070, @rec_ep_071, @rec_ep_072, @rec_ep_073, @rec_ep_074, @rec_ep_075, @rec_ep_076, @rec_ep_077, @rec_ep_078, @rec_ep_079, @rec_ep_080, @rec_ep_081, @rec_ep_082, @rec_ep_083, @rec_ep_084, @rec_ep_085, @rec_ep_086, @rec_ep_087, @rec_ep_088, @rec_ep_089, @rec_ep_090, @rec_ep_091, @rec_ep_092, @rec_ep_093, @rec_ep_094, @rec_ep_095, @rec_ep_096, @rec_ep_097, @rec_ep_098, @rec_ep_099);

SELECT 'RECEITAS COM PELO MENOS TRES VINCULOS COMUNITARIOS' AS verificacao, COUNT(*) AS total
FROM (
    SELECT cr.id_receita
    FROM tbl_comunidade_receita cr
    WHERE cr.id_receita IN (@rec_ep_001, @rec_ep_002, @rec_ep_003, @rec_ep_004, @rec_ep_005, @rec_ep_006, @rec_ep_007, @rec_ep_008, @rec_ep_009, @rec_ep_010, @rec_ep_011, @rec_ep_012, @rec_ep_013, @rec_ep_014, @rec_ep_015, @rec_ep_016, @rec_ep_017, @rec_ep_018, @rec_ep_019, @rec_ep_020, @rec_ep_021, @rec_ep_022, @rec_ep_023, @rec_ep_024, @rec_ep_025, @rec_ep_026, @rec_ep_027, @rec_ep_028, @rec_ep_029, @rec_ep_030, @rec_ep_031, @rec_ep_032, @rec_ep_033, @rec_ep_034, @rec_ep_035, @rec_ep_036, @rec_ep_037, @rec_ep_038, @rec_ep_039, @rec_ep_040, @rec_ep_041, @rec_ep_042, @rec_ep_043, @rec_ep_044, @rec_ep_045, @rec_ep_046, @rec_ep_047, @rec_ep_048, @rec_ep_049, @rec_ep_050, @rec_ep_051, @rec_ep_052, @rec_ep_053, @rec_ep_054, @rec_ep_055, @rec_ep_056, @rec_ep_057, @rec_ep_058, @rec_ep_059, @rec_ep_060, @rec_ep_061, @rec_ep_062, @rec_ep_063, @rec_ep_064, @rec_ep_065, @rec_ep_066, @rec_ep_067, @rec_ep_068, @rec_ep_069, @rec_ep_070, @rec_ep_071, @rec_ep_072, @rec_ep_073, @rec_ep_074, @rec_ep_075, @rec_ep_076, @rec_ep_077, @rec_ep_078, @rec_ep_079, @rec_ep_080, @rec_ep_081, @rec_ep_082, @rec_ep_083, @rec_ep_084, @rec_ep_085, @rec_ep_086, @rec_ep_087, @rec_ep_088, @rec_ep_089, @rec_ep_090, @rec_ep_091, @rec_ep_092, @rec_ep_093, @rec_ep_094, @rec_ep_095, @rec_ep_096, @rec_ep_097, @rec_ep_098, @rec_ep_099)
    GROUP BY cr.id_receita
    HAVING COUNT(*) >= 3
) AS receitas_comunidade;

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Pão de leite caseiro', 'Pão macio e levemente adocicado, feito com leite, manteiga e fermento biológico.', '01:30:00', 'https://images.unsplash.com/photo-1707915317302-9565553eea02?auto=format&fit=crop&w=1200', NULL, 1, 2, 2, @usr_ep_01);
SET @rec_pao_leite = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Farinha de trigo', '500', @rec_pao_leite, 1),
('Leite', '250', @rec_pao_leite, 3),
('Açúcar', '50', @rec_pao_leite, 1),
('Manteiga', '50', @rec_pao_leite, 1),
('Ovo', '1', @rec_pao_leite, 5),
('Fermento biológico seco', '10', @rec_pao_leite, 1),
('Sal', '8', @rec_pao_leite, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Aqueça o leite e dissolva nele o açúcar, a manteiga e o fermento.', 1, @rec_pao_leite),
('Misture a farinha, o ovo e o sal, sove até obter uma massa lisa, deixe crescer até dobrar de volume e modele.', 2, @rec_pao_leite),
('Coloque em forma untada, deixe crescer de novo e asse a 180°C por cerca de 30 minutos.', 3, @rec_pao_leite);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (12, @rec_pao_leite);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_pao_leite, 2), (@rec_pao_leite, 12);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_07, @rec_pao_leite);

INSERT INTO tbl_receita (titulo, descricao, tempo, foto, video, id_custo, id_dificuldade, id_porcao, id_usuario) VALUES (
'Limonada com hortelã', 'Bebida refrescante de limão e hortelã, adoçada na medida e servida bem gelada.', '00:10:00', 'https://images.unsplash.com/photo-1623157980612-da2c2cdb4c0b?auto=format&fit=crop&w=1200', NULL, 1, 1, 2, @usr_ep_01);
SET @rec_limonada_hortela = LAST_INSERT_ID();
INSERT INTO tbl_ingrediente (nome, quantidade, id_receita, id_unidade_medida) VALUES
('Limão', '3', @rec_limonada_hortela, 5),
('Hortelã', '10', @rec_limonada_hortela, 1),
('Açúcar', '30', @rec_limonada_hortela, 1),
('Água gelada', '500', @rec_limonada_hortela, 3),
('Gelo', '150', @rec_limonada_hortela, 1);
INSERT INTO tbl_modo_preparo (metodo_preparo, ordem_preparo, id_receita) VALUES
('Esprema o suco dos limões e reserve.', 1, @rec_limonada_hortela),
('Bata a hortelã com o açúcar e um pouco de água, depois coe.', 2, @rec_limonada_hortela),
('Misture o suco, a calda de hortelã e a água gelada, sirva com gelo.', 3, @rec_limonada_hortela);
INSERT INTO tbl_receita_categoria (id_categoria, id_receita) VALUES (17, @rec_limonada_hortela);
INSERT INTO tbl_tag_receita (id_receita, id_tag) VALUES (@rec_limonada_hortela, 2), (@rec_limonada_hortela, 3);
INSERT INTO tbl_comunidade_receita (id_comunidade, id_receita) VALUES (@com_ep_27, @rec_limonada_hortela);

INSERT INTO tbl_usuario (nome, username, email, senha, data_nascimento, descricao, banner_url, foto_perfil, email_verificado) VALUES
('Marcel', 'marcel_prof', '09matheushenry@gmail.com', '$2b$10$NVWpA2wmNYY0FDPqzjxUQOvXqXnkFUeo27aT0gyzh7LgdOtBf9RZC', '1990-05-14', 'Prof e cozinheiro', 'https://imgs.search.brave.com/FTGr8w4qpJcbuPCz-AD_-DN42RIOBd5v_bFjlm_HjO0/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlem4u/Y29tL3RpL2ZvdG9z/LWdyYXRpcy90Mi8z/MzExOTQwNy1tYXNj/dWxpbm8tY2hlZmUt/ZGUtY296aW5oYS1j/b3ppbmhhbmRvLWFz/LXJlc3RhdXJhbnRl/LWFpLWdlbmVyYXRp/dm8tZ3JhdGlzLWZv/dG8uanBn', 'https://cdn.phototourl.com/anon/2026-12-04-2a45fdd4-5c42-490c-bdc9-a84f45ef19af.png', TRUE),
('Fernando Leonid', 'fernando_leonid', 'fernando.leonid@entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1994-03-08', 'Nao sei fazer um miojo', 'https://imgs.search.brave.com/whjA-Sj7unnVvVNiniBzdZHFLI_RWGDGswyqlozF580/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5pc3RvY2twaG90/by5jb20vaWQvNTE4/MjQ0MDk4L3B0L2Zv/dG8vYXJyb3otY29t/LWJhdGF0YXMtZS1j/YXJuZS5qcGc_cz02/MTJ4NjEyJnc9MCZr/PTIwJmM9VTk1bm5m/RDFQWmtTSTdIbkZz/a3oyNEpxd1BmMUpU/elNsSjVUeTZHaEl1/cz0', 'https://cdn.phototourl.com/anon/2026-12-04-1546eb7f-30ff-470c-aa69-ae60ce672ef7.jpg', TRUE),
('Yuri Komuta', 'yuri_komuta', 'yuri.komuta@entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1992-09-21', 'Churrasco caseiro, carnes e receitas de fim de semana.', 'https://imgs.search.brave.com/q15NQguDWDJ7_7nC-Iub0inUsO9g74HiPIoh2NRga0c/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5pc3RvY2twaG90/by5jb20vaWQvMTMx/MzM4NDg0NC9wdC9m/b3RvL2ZlaWpvYWRh/LWEtdHlwaWNhbC1i/cmF6aWxpYW4tZm9v/ZC5qcGc_cz02MTJ4/NjEyJnc9MCZrPTIw/JmM9ekF6TS12dVQx/LUU2YXNJRWpaMlR5/bmpfSUFIaUtmUVBi/MmdiOXBmZkRaVT0', 'https://cdn.phototourl.com/anon/2026-12-04-aae5fdfd-f100-4212-ac57-33d329002125.jpg', TRUE),
('Celso Furtado', 'celso_furtado', 'celso.furtado@entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1988-11-02', 'Arroz soltinho, feijão e comida de todo dia.', 'https://imgs.search.brave.com/H6h6hPnDXNypeVTbdF72qewh-7ZBNdMrA3jBidSmHO8/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pbWcu/bWFnbmlmaWMuY29t/L2ZvdG9zLWdyYXRp/cy9jYXNhbC1jb3pp/bmhhbmRvLW8tamFu/dGFyLWp1bnRvc18y/My0yMTUyMDI0NjU5/LmpwZz9zZW10PWFp/c190ZXN0X2Imdz03/NDAmcT04MA', 'https://cdn.phototourl.com/anon/2026-12-04-6f8a13ce-df67-41fe-8339-49bfbaf7e281.jpg', TRUE),
('Wendel Santos', 'wendel_santos', 'wendel.santos@entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1996-07-30', 'Pratos de forno e receitas para a família.', 'https://imgs.search.brave.com/LkfU9JaDmpiL6HlPRokgxsCZiq1xEjzXWTa2Yti5bC8/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9pbWcu/bWFnbmlmaWMuY29t/L2ZvdG9zLXByZW1p/dW0vY2FzYWwtZmVs/aXotY296aW5oYW5k/by1qdW50by1lbS11/bWEtY296aW5oYS1pbHVtaW5hZGEtby1ob21lbS1waWNhLXZlZ2V0YWlzLWVucXVhbnRvLWEtbXVsaGVyLW1leGUtYS1wYW5lbGEtbm8tZm9nYW8tcGVyZmVpdG8tcGFyYS1jb25jZWl0b3MtZGUtZXN0aWxvLWRlLXZpZGEtYWxpbWVudGFjYW8tc2F1ZGF2ZWwtZS1yZWxhY2lvbmFtZW50b3NfOTQxMjAtNTAzOC5qcGc_/c2VtdD1haXNfaHlicmlkJnc9NzQwJnE9ODA', 'https://cdn.phototourl.com/anon/2026-12-04-1b5defeb-aea3-4e63-b1e3-f68e9fb4a019.jpg', TRUE),
('Luiz Antonia', 'luiz_antonia', 'luiz.antonia@entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1991-02-17', 'Lanches, pães caseiros e receitas rápidas.', 'https://imgs.search.brave.com/W8ZTnswds-lXG8R8UDflOG47A26odZj4jwYyNN5MYKQ/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pbWcu/bWFnbmlmaWMuY29t/L2ZvdG9zLXByZW1p/dW0vY2FzYWwtZmVs/aXotY296aW5oYW5k/by1qdW50by1lbS1jb3ppbmhhLXJ1c3RpY2EtYWNvbmNoZWdhbnRlLWNvbS1wcmF0ZWxlaXJhcy1kZS1tYWRlaXJhLWUtcGxhbnRhcy1lbS12YXNvc18xMTYzMzcwLTE5MzY4LmpwZz9zZW10PWFpc19oeWJyaWQmdz03NDAmcT04MA', 'https://cdn.phototourl.com/anon/2026-12-04-f520c949-dc43-4c7b-83d2-5b79b70a2ed8.jpg', TRUE),
('Diego Morais', 'diego_morais', 'diego.morais@entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1993-06-11', 'Saladas frescas e pratos leves para o dia a dia.', 'https://imgs.search.brave.com/FTOJVPDxegOpBVfGpHzTH2Dz7J8UttiifB4r6NggtuM/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pbWcu/bWFnbmlmaWMuY29t/L2ZvdG9zLXByZW1p/dW0vY2hlZi1wcm9m/aXNzaW9uYWwtY296/aW5oYW5kby1lbS11/bWEtY296aW5oYS1y/dXN0aWNhLWNvbS1w/cm9kdXRvcy1mcmVz/Y29zLWUtaW5ncmVk/aWVudGVzLWRlbGlj/aW9zb3MtYWlnNThf/MzE5NjUtNTQ3Njgw/LmpwZz9zZW10PWFp/c19oeWJyaWQmdz03/NDAmcT04MA', 'https://cdn.phototourl.com/anon/2026-12-04-9937e1bc-b7e5-4c8f-847e-f6f697e424aa.jpg', TRUE),
('João', 'joao_cozinha', 'joao.cozinha@entrepanelas.com', '$2b$10$4TLX.PxEc3/l94fnHytJwesid0qK3Uys.n6jUAKnuwf6F8kQfuld2', '1999-10-05', 'Comida de panela, caldos e receitas simples.', 'https://images.unsplash.com/photo-1623157980612-da2c2cdb4c0b?auto=format&fit=crop&w=1600', 'https://avatars.githubusercontent.com/u/56160441?v=4', TRUE);

SET @usr_marcel_prof = (SELECT id FROM tbl_usuario WHERE username = 'marcel_prof');
SET @usr_fernando_leonid = (SELECT id FROM tbl_usuario WHERE username = 'fernando_leonid');
SET @usr_yuri_komuta = (SELECT id FROM tbl_usuario WHERE username = 'yuri_komuta');
SET @usr_celso_furtado = (SELECT id FROM tbl_usuario WHERE username = 'celso_furtado');
SET @usr_wendel_santos = (SELECT id FROM tbl_usuario WHERE username = 'wendel_santos');
SET @usr_luiz_antonia = (SELECT id FROM tbl_usuario WHERE username = 'luiz_antonia');
SET @usr_diego_morais = (SELECT id FROM tbl_usuario WHERE username = 'diego_morais');
SET @usr_joao_cozinha = (SELECT id FROM tbl_usuario WHERE username = 'joao_cozinha');

INSERT INTO tbl_comunidade_usuario (id_comunidade, id_usuario, eh_criador) VALUES
(@com_ep_15, @usr_marcel_prof, FALSE),
(@com_ep_17, @usr_marcel_prof, FALSE),
(@com_ep_08, @usr_fernando_leonid, FALSE),
(@com_ep_13, @usr_yuri_komuta, FALSE),
(@com_ep_20, @usr_celso_furtado, FALSE),
(@com_ep_26, @usr_wendel_santos, FALSE),
(@com_ep_09, @usr_luiz_antonia, FALSE),
(@com_ep_12, @usr_diego_morais, FALSE),
(@com_ep_22, @usr_joao_cozinha, FALSE);

INSERT INTO tbl_seguindo_seguidor (id_seguindo, id_seguidor) VALUES
(@usr_fernando_leonid, @usr_marcel_prof),
(@usr_yuri_komuta, @usr_marcel_prof),
(@usr_celso_furtado, @usr_marcel_prof),
(@usr_wendel_santos, @usr_marcel_prof),
(@usr_luiz_antonia, @usr_marcel_prof),
(@usr_diego_morais, @usr_marcel_prof),
(@usr_joao_cozinha, @usr_marcel_prof),
(@usr_marcel_prof, @usr_fernando_leonid),
(@usr_yuri_komuta, @usr_fernando_leonid),
(@usr_celso_furtado, @usr_fernando_leonid),
(@usr_wendel_santos, @usr_fernando_leonid),
(@usr_luiz_antonia, @usr_fernando_leonid),
(@usr_diego_morais, @usr_fernando_leonid),
(@usr_joao_cozinha, @usr_fernando_leonid),
(@usr_marcel_prof, @usr_yuri_komuta),
(@usr_fernando_leonid, @usr_yuri_komuta),
(@usr_celso_furtado, @usr_yuri_komuta),
(@usr_wendel_santos, @usr_yuri_komuta),
(@usr_luiz_antonia, @usr_yuri_komuta),
(@usr_diego_morais, @usr_yuri_komuta),
(@usr_joao_cozinha, @usr_yuri_komuta),
(@usr_marcel_prof, @usr_celso_furtado),
(@usr_fernando_leonid, @usr_celso_furtado),
(@usr_yuri_komuta, @usr_celso_furtado),
(@usr_wendel_santos, @usr_celso_furtado),
(@usr_luiz_antonia, @usr_celso_furtado),
(@usr_diego_morais, @usr_celso_furtado),
(@usr_joao_cozinha, @usr_celso_furtado),
(@usr_marcel_prof, @usr_wendel_santos),
(@usr_fernando_leonid, @usr_wendel_santos),
(@usr_yuri_komuta, @usr_wendel_santos),
(@usr_celso_furtado, @usr_wendel_santos),
(@usr_luiz_antonia, @usr_wendel_santos),
(@usr_diego_morais, @usr_wendel_santos),
(@usr_joao_cozinha, @usr_wendel_santos),
(@usr_marcel_prof, @usr_luiz_antonia),
(@usr_fernando_leonid, @usr_luiz_antonia),
(@usr_yuri_komuta, @usr_luiz_antonia),
(@usr_celso_furtado, @usr_luiz_antonia),
(@usr_wendel_santos, @usr_luiz_antonia),
(@usr_diego_morais, @usr_luiz_antonia),
(@usr_joao_cozinha, @usr_luiz_antonia),
(@usr_marcel_prof, @usr_diego_morais),
(@usr_fernando_leonid, @usr_diego_morais),
(@usr_yuri_komuta, @usr_diego_morais),
(@usr_celso_furtado, @usr_diego_morais),
(@usr_wendel_santos, @usr_diego_morais),
(@usr_luiz_antonia, @usr_diego_morais),
(@usr_joao_cozinha, @usr_diego_morais),
(@usr_marcel_prof, @usr_joao_cozinha),
(@usr_fernando_leonid, @usr_joao_cozinha),
(@usr_yuri_komuta, @usr_joao_cozinha),
(@usr_celso_furtado, @usr_joao_cozinha),
(@usr_wendel_santos, @usr_joao_cozinha),
(@usr_luiz_antonia, @usr_joao_cozinha),
(@usr_diego_morais, @usr_joao_cozinha);