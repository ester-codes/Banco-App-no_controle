CREATE DATABASE IF NOT EXISTS no_controle
  CHARACTER SET utf8mb4 -- Defini os caracteres que o banco consegue armazenar 
  COLLATE utf8mb4_unicode_ci; -- Regras de comparação. ex: Ester = ester.
USE no_controle;

CREATE TABLE usuarios (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nome        VARCHAR(100) NOT NULL,
    email       VARCHAR(150) NOT NULL UNIQUE,
    senha_hash  VARCHAR(255) NOT NULL,
    ativo       TINYINT(1) NOT NULL DEFAULT 1, -- Comando para nos mostrar se o resgistro está ativo ou inativo.
    criado_em   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE registro_login (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id     INT NULL,
    email_tentado  VARCHAR(150) NOT NULL,
    sucesso        TINYINT(1) NOT NULL,
    data_hora      DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip             VARCHAR(45) NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE SET NULL,
    INDEX idx_login_usuario (usuario_id, data_hora) -- Criamos uma etsrutura auxiliar para facilitar a consulta dos registros.
);

CREATE TABLE orcamentos (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id  INT NOT NULL,
    mes         TINYINT NOT NULL DEFAULT 0,
    renda       DECIMAL(12,2) NOT NULL DEFAULT 0,
    UNIQUE KEY uq_usuario_mes (usuario_id, mes),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    CHECK (mes BETWEEN 0 AND 12) 
    -- CHECK: define uma regra de validação para os dados.
	-- BETWEEN: verifica se o valor está dentro do intervalo permitido
    -- Exemplo: Aqui criamos a regra de que o mês precisa ser maior que 1, mas menor do que 12. 
);


CREATE TABLE categorias (
    id                 INT AUTO_INCREMENT PRIMARY KEY,
    orcamento_id       INT NOT NULL,
    nome               VARCHAR(100) NOT NULL,
    limite_percentual  DECIMAL(5,2) NOT NULL DEFAULT 0,
    FOREIGN KEY (orcamento_id) REFERENCES orcamentos(id) ON DELETE CASCADE
);


CREATE TABLE entradas (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    categoria_id  INT NOT NULL,
    valor         DECIMAL(12,2) NOT NULL,
    vencimento    DATE NULL,
    observacao    VARCHAR(255) NOT NULL DEFAULT '',
    pago          TINYINT(1) NOT NULL DEFAULT 0,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id) ON DELETE CASCADE,
    INDEX idx_vencimento (vencimento)
);

INSERT INTO usuarios 
( id, nome, email, senha_hash, criado_em)
VALUES 
('11', 'Lucas Silva', 'lucas.silva@email.com', '$2b$12$e8Y7zHkF9A2bO8z.YtIHeuW5kE9Z.d9iE2R8H0N2P.u8YQ9JkLmSa', '2026-01-10'),
('12', 'Mariana Costa', 'mariana.costa@email.com', '$2b$12$kP1r8vW9L2mQ7x.TsKJhYeR4jD8Y.c8hD1Q7G9M1O.t7XP8IjKlRa', '2026-01-15'),
('13', 'Rafael Santos', 'rafael.santos@email.com', '$2b$12$mQ3t0xY1N4oS9z.VuMLjAeT6lF0A.e0jF3S9I1O3Q.v9ZR0KlMnTc', '2026-02-01'),
('14', 'Beatriz Oliveira', 'beatriz.oliveira@email.com', '$2b$12$oT5v2zA3P6qU1b.XwONlCgV8nH2C.g2lH5U1K3Q5S.x1BT2MnOpVe', '2026-02-18'),
('15', 'Gabriel Souza', 'gabriel.souza@email.com', '$2b$12$pU6w3aB4Q7rV2c.YxPOmDhW9oI3D.h3mI6V2L4R6T.y2CU3NoPqWf', '2026-02-25'),
('16', 'Larissa Pereira', 'larissa.pereira@email.com', '$2b$12$qV7x4bC5R8sW3d.ZyQPnEiX0pJ4E.i4nJ7W3M5S7U.z3DV4OpQrXg', '2026-03-02'),
('17', 'Thiago Lima', 'thiago.lima@email.com', '$2b$12$rW8y5cD6S9tX4e.AzRQoFjY1qK5F.j5oK8X4N6T8V.a4EW5PqRsYh', '2026-03-10'),
('18', 'Camila Rodrigues', 'camila.rodrigues@email.com', '$2b$12$sX9z6dE7T0uY5f.BaSRpGkZ2rL6G.k6pL9Y5O7U9W.b5FX6QrStZi', '2026-03-15'),
('19', 'Rodrigo Almeida', 'rodrigo.almeida@email.com', '$2b$12$tY0a7eF8U1vZ6g.CbTSqHla3sM7H.l7qM0Z6P8V0X.c6GY7RsTuAj', '2026-03-22'),
('20', 'Juliana Ferreira', 'juliana.ferreira@email.com', '$2b$12$uZ1b8fG9V2wa7h.DcUTtImb4tN8I.m8rN1a7Q9W1Y.d7HZ8StUvBk', '2026-04-05'),
('21', 'Felipe Barbosa', 'felipe.barbosa@email.com', '$2b$12$vA2c9gH0W3xb8i.EdVUuJnc5uO9J.n9sO2b8R0X2Z.e8IA9TuVwCl', '2026-04-12'),
('22', 'Amanda Carvalho', 'amanda.carvalho@email.com', '$2b$12$wB3d0hI1X4yc9j.FeWVvKod6vP0K.o0tP3c9S1Y3a.f9JB0UvWxDm', '2026-04-18'),
('23', 'Bruno Martins', 'bruno.martins@email.com', '$2b$12$xC4e1iJ2Y5zd0k.GfXWwLpe7wQ1L.p1uQ4d0T2Z4b.g0KC1VwXyEn', '2026-05-01'),
('24', 'Leticia Gomes', 'leticia.gomes@email.com', '$2b$12$yD5f2jK3Z6ae1l.HgYXxMqf8xR2M.q2vR5e1U3a5c.h1LD2WxYzFo', '2026-05-09'),
('25', 'Diego Ribeiro', 'diego.ribeiro@email.com', '$2b$12$zE6g3kL4a7bf2m.IhZYyNrg9yS3N.r3wS6f2V4b6d.i2ME3XzZaGp', '2026-05-17'),
('26', 'Natalia Cardoso', 'natalia.cardoso@email.com', '$2b$12$aF7h4lM5b8cg3n.JiAZzOsh0zT4O.s4xT7g3W5c7e.j3NF4YaAbHq', '2026-05-24'),
('27', 'Lucas Moreira', 'lucas.moreira@email.com', '$2b$12$bG8i5mN6c9dh4o.KjBAaPti1aU5P.t5yU8h4X6d8f.k4OG5ZbBcIr', '2026-06-02'),
('28', 'Fernanda Dias', 'fernanda.dias@email.com', '$2b$12$cH9j6nO7d0ei5p.LkCBbQuj2bV6Q.u6zV9i5Y7e9g.l5PH6acCdJs', '2026-06-11'),
('29', 'Vinicius Castro', 'vinicius.castro@email.com', '$2b$12$dI0k7oP8e1fj6q.MlDCcRvk3cW7R.v7aW0j6Z8f0h.m6QI7bdDeKt', '2026-06-19'),
('30', 'Patricia Rocha', 'patricia.rocha@email.com', '$2b$12$eJ1l8pQ9f2gk7r.NmEDdSwl4dX8S.w8bX1k7a9g1i.n7RJ8ceEfLu', '2026-06-28'),
('31', 'Gustavo Mendes', 'gustavo.mendes@email.com', '$2b$12$fK2m9qR0g3hl8s.OnFEeTxm5eY9T.x9cY2l8b0h2j.o8SK9dfFgMv', '2026-07-04'),
('32', 'Aline Cavalcanti', 'aline.cavalcanti@email.com', '$2b$12$gL3n0rS1h4im9t.PoGFfUyn6fZ0U.y0dZ3m9c1i3k.p9TL0egGhNw', '2026-07-12'),
('33', 'Eduardo Araujo', 'eduardo.araujo@email.com', '$2b$12$hM4o1sT2i5jn0u.QpHGgVzo7ga1V.z1ea4n0d2j4l.q0UM1fhHiOx', '2026-07-20'),
('34', 'Jessica Ramos', 'jessica.ramos@email.com', '$2b$12$iN5p2tU3j6ko1v.RqIHhWap8hb2W.a2fb5o1e3k5m.r1VN2giIjPy', '2026-08-01'),
('35', 'Marcelo Teixeira', 'marcelo.teixeira@email.com', '$2b$12$jO6q3uV4k7lp2w.SrJIiXbq9ic3X.b3gc6p2f4l6n.s2WO3hjJkQz', '2026-08-08'),
('36', 'Vanessa Barros', 'vanessa.barros@email.com', '$2b$12$kP7r4vW5l8mq3x.TsKJjYcr0jd4Y.c4hd7q3g5m7o.t3XP4ikKlR0', '2026-08-16'),
('37', 'Leandro Vieira', 'leandro.vieira@email.com', '$2b$12$lQ8s5wX6m9nr4y.UtLKkZds1ke5Z.d5ie8r4h6n8p.u4YQ5jlLmS1', '2026-08-25'),
('38', 'Bruna Freire', 'bruna.freire@email.com', '$2b$12$mR9t6xY7n0os5z.VuMLlAet2lf6a.e6jf9s5i7o9q.v5ZR6kmMnT2', '2026-09-03'),
('39', 'Leonardo Pinto', 'leonardo.pinto@email.com', '$2b$12$nS0u7yZ8o1pt6a.WvNMmBfu3mg7b.f7kg0t6j8p0r.w6aS7lnNoU3', '2026-09-12'),
('40', 'Carla Nogueira', 'carla.nogueira@email.com', '$2b$12$oT1v8zA9p2qu7b.XwONnCgv4nh8c.g8lh1u7k9q1s.x7bT8moOpV4', '2026-09-20');

INSERT INTO registro_login
(id, usuario_id, email_tentado, sucesso, data_hora)
VALUES
('101', '11', 'lucas.silva@email.com', 1, '2026-02-20 08:30'),
('102', '12', 'mariana.costa@email.com', 1, '2026-02-20 09:15'),
('103', '13', 'rafael.santos@email.com', 1, '2026-02-21 14:00'),
('104', '14', 'beatriz.oliveira@email.com', 1, '2026-02-22 18:45'),
('105', '11', 'lucas.silva@email.com', 1,  '2026-02-23 10:05'),
('106', '15', 'gabriel.souza@email.com', 1, '2026-03-01 07:45'),
('107', '16', 'larissa.pereira@email.com', 1, '2026-03-03 08:20'),
('108', '17', 'thiago.lima@email.com', 1, '2026-03-11 11:10'),
('109', '18', 'camila.rodrigues@email.com', 1,  '2026-03-16 16:30'),
('110', '19', 'rodrigo.almeida@email.com', 0, '2026-03-23 09:05'),
('111', '20', 'juliana.ferreira@email.com', 0, '2026-04-06 14:15'),
('112', '21', 'felipe.barbosa@email.com', 1, '2026-04-13 10:40'),
('113', '22', 'amanda.carvalho@email.com', 1, '2026-04-19 19:25'),
('114', '23', 'bruno.martins@email.com', 1, '2026-05-02 08:50'),
('115', '24', 'leticia.gomes@email.com', 1,  '2026-05-10 12:00'),
('116', '25', 'diego.ribeiro@email.com', 1, '2026-05-18 15:35'),
('117', '26', 'natalia.cardoso@email.com', 1, '2026-05-25 17:50'),
('118', '27', 'lucas.moreira@email.com', 1,  '2026-06-03 08:15'),
('119', '28', 'fernanda.dias@email.com', 1,  '2026-06-12 11:45'),
('120', '29', 'vinicius.castro@email.com', 1, '2026-06-20 13:20'),
('121', '30', 'patricia.rocha@email.com', 1, '2026-06-29 09:30'),
('122', '31', 'gustavo.mendes@email.com', 1, '2026-07-05 16:10'),
('123', '32', 'aline.cavalcanti@email.com', 1, '2026-07-13 18:05'),
('124', '33', 'eduardo.araujo@email.com', 1, '2026-07-21 10:20'),
('125', '34', 'jessica.ramos@email.com', 1, '2026-08-02 14:40'),
('126', '35', 'marcelo.teixeira@email.com', 1, '2026-08-09 11:15'),
('127', '36', 'vanessa.barros@email.com', 1, '2026-08-17 08:35'),
('128', '37', 'leandro.vieira@email.com', 1, '2026-08-26 15:55'),
('129', '38', 'bruna.freire@email.com', 0, '2026-09-04 19:10'),
('130', '39', 'leonardo.pinto@email.com', 1, '2026-09-13 21:00');

INSERT INTO orcamentos
(id, usuario_id, mes, renda)
VALUES
('201', '11', '10', '4500.00'),
('202', '12', '10', '3800.00'),
('203', '13', '11', '5200.00'),
('204', '14', '11', '4100.00'),
('205', '15', '11', '4900.00'),
('206', '16', '11', '3600.00'),
('207', '17', '12', '6100.00'),
('208', '18', '12', '4300.00'),
('209', '19', '12', '5500.00'),
('210', '20', '12', '3950.00'),
('211', '21', '1', '4700.00'),
('212', '22', '1', '3400.00'),
('213', '23', '1', '5800.00'),
('214', '24', '1', '4250.00'),
('215', '25', '2', '6400.00'),
('216', '26', '2', '3750.00'),
('217', '27', '2', '5100.00'),
('218', '28', '2', '4600.00'),
('219', '29', '3', '7200.00'),
('220', '30', '3', '3900.00'),
('221', '31', '3', '4850.00'),
('222', '32', '3', '3500.00'),
('223', '33', '4', '5300.00'),
('224', '34', '4', '4150.00'),
('225', '35', '4', '6800.00'),
('226', '36', '4', '3650.00'),
('227', '37', '5', '5000.00'),
('228', '38', '5', '4400.00'),
('229', '39', '5', '5900.00'),
('230', '40', '9', '4050.00');

INSERT INTO categorias
(id, orcamento_id, nome, limite_percentual)
VALUES
('301', '201', 'Internet e Telefonia', '25.00'),
('302', '201', 'Cartão de Crédito', '75.00'),
('303', '202', 'Moradia e Aluguel', '65.00'),
('304', '202', 'Supermercado', '35.00'),
('305', '203', 'Transporte e Mobilidade', '40.00'),
('306', '203', 'Saúde e Farmácia', '60.00'),
('307', '204', 'Alimentação', '70.00'),
('308', '204', 'Lazer e Streaming', '30.00'),
('309', '205', 'Condomínio e IPTU', '50.00'),
('310', '205', 'Cursos e Livros', '50.00'),
('311', '206', 'Feira', '55.00'),
('312', '206', 'Combustível e Estacionamento', '45.00'),
('313', '207', 'Fatura Emprestimo', '50.00'),
('314', '207', 'Reserva de Emergência', '50.00'),
('315', '208', 'Água', '65.00'),
('316', '208', 'Energia Elétrica', '35.00'),
('317', '209', 'Restaurantes e Delivery', '45.00'),
('318', '209', 'Viagens e Passeios', '55.00'),
('319', '210', 'Academia e Suplementos', '40.00'),
('320', '210', 'Compras de Mercado', '60.00'),
('321', '211', 'Financiamento Habitacional', '60.00'),
('322', '212', 'Padaria e Café', '50.00'),
('323', '213', 'Aplicativos de Transporte', '35.00'),
('324', '214', 'Escola Crianças', '20.00'),
('325', '215', 'Compras Parceladas Cartão', '45.00'),
('326', '216', 'Gastos Diversos', '55.00'),
('327', '217', 'Consultas e Medicamentos', '30.00'),
('328', '218', 'Jogos e Assinaturas Digitais', '25.00'),
('329', '219', 'Faculdade e Material Didático', '40.00'),
('330', '220', 'Concerto Carro', '50.00');

INSERT INTO entradas 
(id, categoria_id, valor, vencimento, observacao, pago)
VALUES
('401', '301', '149.90', '2026-10-10', 'Internet e Telefonia', 1),
('402', '302', '820.40', '2026-10-15', 'Cartão de Crédito', 0),
('403', '303', '1250.00', '2026-10-05', 'Moradia e Aluguel', 1),
('404', '304', '485.30', '2026-10-20', 'Supermercado', 0),
('405', '305', '210.50', '2026-11-08', 'Transporte e Mobilidade', 0),
('406', '306', '175.80', '2026-11-14', 'Saúde e Farmácia', 1),
('407', '307', '320.00', '2026-11-18', 'Alimentação e Refeição', 1),
('408', '308', '89.90', '2026-11-25', 'Lazer e Streaming', 0),
('409', '309', '1380.00', '2026-11-05', 'Taxa de condomínio e parcela IPTU', 1),
('410', '310', '290.00', '2026-11-12', 'Curso de extensão e apostilas', 1),
('411', '311', '540.20', '2026-11-20', 'Frutas, verduras e legumes da feira', 0),
('412', '312', '195.00', '2026-11-15', 'Gasolina e vaga de estacionamento', 1),
('413', '313', '1120.75', '2026-12-10', 'Parcela mensal do empréstimo', 0),
('414', '314', '900.00', '2026-12-05', 'Aplicação para reserva de emergência', 1),
('415', '315', '145.00', '2026-12-07', 'Conta de água residencial', 1),
('416', '316', '265.40', '2026-12-18', 'Conta de energia elétrica', 0),
('417', '317', '430.00', '2026-12-22', 'Jantares fora e pedidos por app', 0),
('418', '318', '650.00', '2026-12-28', 'Passeio e hospedagem de fim de ano', 0),
('419', '319', '220.00', '2026-12-11', 'Mensalidade academia e suplementos', 1),
('420', '320', '510.80', '2026-12-19', 'Compras de mercado e açougue', 1),
('421', '321', '1320.00', '2027-01-05', 'Prestação do financiamento imóvel', 0),
('422', '322', '470.00', '2027-01-14', 'Café da manhã e lanches na padaria', 0),
('423', '323', '240.00', '2027-01-10', 'Corridas de carro por aplicativo', 1),
('424', '324', '129.90', '2027-01-12', 'Mensalidade escolar das crianças', 1),
('425', '325', '980.00', '2027-02-15', 'Parcelas de compras no cartão', 0),
('426', '326', '560.45', '2027-02-20', 'Despesas variadas do mês', 0),
('427', '327', '185.00', '2027-02-09', 'Consulta médica e medicamentos', 1),
('428', '328', '115.00', '2027-02-25', 'Jogos e assinaturas digitais', 1),
('429', '329', '350.00', '2027-03-10', 'Mensalidade faculdade e livros', 1),
('430', '330', '310.60', '2027-03-18', 'Manutenção e peças do carro', 0);

SELECT id, nome, email, criado_em
FROM usuarios 
WHERE ativo= 1;

SELECT id, categoria_id, valor, vencimento, observacao
FROM entradas
WHERE pago = 0 AND (valor >= 500.00 OR vencimento LIKE '2026-10-%');

SELECT id, valor, vencimento, observacao
FROM entradas
WHERE observacao LIKE '%Supermercado%' OR observacao LIKE '%Aluguel%';

SELECT id, usuario_id, mes, renda
FROM orcamentos 
WHERE mes IN (10, 11, 12);

SELECT id, categoria_id, valor, vencimento, observacao
FROM entradas 
WHERE valor BETWEEN 200.00 AND 900.00;

SELECT id, observacao, valor, vencimento 
FROM entradas 
ORDER BY valor DESC
LIMIT 5; 

SELECT 
   COUNT(*) AS qtd_entradas,
   SUM(valor) AS total_entradas,
   AVG(valor) AS media_entradas, 
   MAX(valor) AS maior_entradas, 
   MIN(valor) AS minimo_entrada
FROM entradas;

SELECT mes, 
   COUNT(*) AS qnt_orcamentos,
   SUM(renda) AS renda_total_mes
FROM orcamentos
GROUP BY mes -- Agrupamento por mês 
HAVING SUM(renda) > 15000.00; -- Filtra o resultado do agrupamento por mês. 

SELECT 
   u.nome AS usuario,
   o.mes,
   c.nome AS categoria, 
   e.observacao, 
   e.valor,
   e.pago 
FROM entradas e 
INNER JOIN categorias c ON e.categoria_id = c.id
INNER JOIN orcamentos o ON c.orcamento_id = o.id
INNER JOIN usuarios u ON o.usuario_id = u.id;

SELECT 
   u.nome AS usuarios, 
   c.nome AS categoria, 
   e.observacao, 
   e.valor, 
   e.vencimento 
FROM entradas e 
INNER JOIN categorias c ON e.categoria_id = c.id
INNER JOIN orcamentos o ON c.orcamento_id = o.id
INNER JOIN usuarios u ON o.usuario_id = u.id 
WHERE e.pago = 0
ORDER BY e.vencimento ASC; -- JOIN + WHERE + ORDER BY: relatório de contas em aberto organizadas por data de vencimento mais próxima (ASC)
