-- ==========================================
-- INSERÇÃO DE CLIENTES
-- ==========================================

INSERT INTO clientes (nome, estado) VALUES
('João Silva', 'SP'),
('Maria Souza', 'RJ'),
('Carlos Lima', 'MG'),
('Ana Oliveira', 'SP'),
('Lucas Santos', 'PR'),
('Fernanda Rocha', 'SC'),
('Juliana Costa', 'BA'),
('Pedro Martins', 'SP'),
('Ricardo Alves', 'RJ'),
('Camila Gomes', 'MG'),
('Bruno Pereira', 'SP'),
('Larissa Mendes', 'GO'),
('Rafael Carvalho', 'RS'),
('Patrícia Nunes', 'PE'),
('Gabriel Ferreira', 'SP'),
('Vanessa Ribeiro', 'RJ'),
('Leonardo Castro', 'SC'),
('Amanda Freitas', 'BA'),
('Thiago Barbosa', 'MG'),
('Carolina Azevedo', 'SP'),
('Marcos Teixeira', 'PR'),
('Tatiane Duarte', 'GO'),
('Vinicius Melo', 'RS'),
('Débora Martins', 'PE'),
('Felipe Araújo', 'SP'),
('Bianca Lopes', 'RJ'),
('Gustavo Moraes', 'SC'),
('Letícia Fernandes', 'BA'),
('André Costa', 'MG'),
('Beatriz Silva', 'SP'),
('Rodrigo Lima', 'PR'),
('Jéssica Souza', 'GO'),
('Paulo Henrique', 'RS'),
('Natália Alves', 'PE'),
('Eduardo Rocha', 'SP'),
('Aline Gomes', 'RJ'),
('Daniel Santos', 'SC'),
('Marina Oliveira', 'BA'),
('Diego Martins', 'MG'),
('Sabrina Costa', 'SP'),
('Henrique Pereira', 'PR'),
('Camila Nogueira', 'GO'),
('Igor Carvalho', 'RS'),
('Viviane Barbosa', 'PE'),
('Matheus Freitas', 'SP'),
('Priscila Ribeiro', 'RJ'),
('Alexandre Castro', 'SC'),
('Renata Teixeira', 'BA'),
('Fábio Duarte', 'MG'),
('Julio César', 'SP');

-- ==========================================
-- INSERÇÃO DE PRODUTOS
-- ==========================================

INSERT INTO produtos (
    id_produto,
    nome_produto,
    categoria,
    preco
)
VALUES

(1, 'Notebook Dell', 'Informática', 4500.00),
(2, 'Notebook Lenovo', 'Informática', 3900.00),
(3, 'Mouse Gamer', 'Periféricos', 120.00),
(4, 'Mouse Sem Fio', 'Periféricos', 90.00),
(5, 'Teclado Mecânico', 'Periféricos', 250.00),
(6, 'Monitor 24', 'Monitores', 950.00),
(7, 'Monitor 27', 'Monitores', 1350.00),
(8, 'Headset Gamer', 'Áudio', 280.00),
(9, 'Webcam Full HD', 'Periféricos', 220.00),
(10, 'SSD 1TB', 'Hardware', 480.00),
(11, 'SSD 512GB', 'Hardware', 290.00),
(12, 'Impressora HP', 'Periféricos', 890.00),
(13, 'Mesa Escritório', 'Móveis', 650.00),
(14, 'Cadeira Gamer', 'Móveis', 1200.00),
(15, 'Notebook Acer', 'Informática', 3700.00),
(16, 'Dock Station', 'Acessórios', 350.00),
(17, 'HD Externo 2TB', 'Hardware', 520.00),
(18, 'Caixa de Som Bluetooth', 'Áudio', 300.00),
(19, 'Microfone USB', 'Áudio', 270.00),
(20, 'Tablet Samsung', 'Mobilidade', 1800.00);

SELECT COUNT(*) FROM clientes;
SELECT COUNT(*) FROM produtos;

-- ==========================================
-- INSERÇÃO DE VENDAS
-- ==========================================

INSERT INTO vendas (
    id_cliente,
    id_produto,
    quantidade,
    data_venda
)
VALUES

(1,1,1,'2025-01-05'),
(2,2,2,'2025-01-06'),
(3,3,1,'2025-01-07'),
(4,4,3,'2025-01-08'),
(5,5,2,'2025-01-09'),
(6,6,1,'2025-01-10'),
(7,7,2,'2025-01-11'),
(8,8,1,'2025-01-12'),
(9,9,2,'2025-01-13'),
(10,10,1,'2025-01-14'),

(11,11,2,'2025-01-15'),
(12,12,1,'2025-01-16'),
(13,13,1,'2025-01-17'),
(14,14,1,'2025-01-18'),
(15,15,1,'2025-01-19'),
(16,16,2,'2025-01-20'),
(17,17,1,'2025-01-21'),
(18,18,3,'2025-01-22'),
(19,19,2,'2025-01-23'),
(20,20,1,'2025-01-24'),

(21,1,1,'2025-02-01'),
(22,2,2,'2025-02-02'),
(23,3,4,'2025-02-03'),
(24,4,2,'2025-02-04'),
(25,5,1,'2025-02-05'),
(26,6,2,'2025-02-06'),
(27,7,1,'2025-02-07'),
(28,8,3,'2025-02-08'),
(29,9,2,'2025-02-09'),
(30,10,1,'2025-02-10'),

(31,11,2,'2025-02-11'),
(32,12,1,'2025-02-12'),
(33,13,2,'2025-02-13'),
(34,14,1,'2025-02-14'),
(35,15,1,'2025-02-15'),
(36,16,3,'2025-02-16'),
(37,17,2,'2025-02-17'),
(38,18,1,'2025-02-18'),
(39,19,2,'2025-02-19'),
(40,20,1,'2025-02-20'),

(41,1,1,'2025-03-01'),
(42,2,1,'2025-03-02'),
(43,3,5,'2025-03-03'),
(44,4,2,'2025-03-04'),
(45,5,3,'2025-03-05'),
(46,6,1,'2025-03-06'),
(47,7,2,'2025-03-07'),
(48,8,1,'2025-03-08'),
(49,9,2,'2025-03-09'),
(50,10,1,'2025-03-10'),

(1,11,1,'2025-03-11'),
(2,12,2,'2025-03-12'),
(3,13,1,'2025-03-13'),
(4,14,1,'2025-03-14'),
(5,15,2,'2025-03-15'),
(6,16,1,'2025-03-16'),
(7,17,2,'2025-03-17'),
(8,18,3,'2025-03-18'),
(9,19,1,'2025-03-19'),
(10,20,2,'2025-03-20'),

(11,1,1,'2025-04-01'),
(12,2,2,'2025-04-02'),
(13,3,3,'2025-04-03'),
(14,4,1,'2025-04-04'),
(15,5,2,'2025-04-05'),
(16,6,1,'2025-04-06'),
(17,7,2,'2025-04-07'),
(18,8,1,'2025-04-08'),
(19,9,2,'2025-04-09'),
(20,10,1,'2025-04-10'),

(21,11,2,'2025-04-11'),
(22,12,1,'2025-04-12'),
(23,13,1,'2025-04-13'),
(24,14,2,'2025-04-14'),
(25,15,1,'2025-04-15'),
(26,16,2,'2025-04-16'),
(27,17,1,'2025-04-17'),
(28,18,3,'2025-04-18'),
(29,19,2,'2025-04-19'),
(30,20,1,'2025-04-20'),

(31,3,5,'2025-05-01'),
(32,3,4,'2025-05-02'),
(33,3,3,'2025-05-03'),
(34,3,2,'2025-05-04'),
(35,3,5,'2025-05-05'),
(36,1,1,'2025-05-06'),
(37,2,2,'2025-05-07'),
(38,5,3,'2025-05-08'),
(39,10,1,'2025-05-09'),
(40,14,2,'2025-05-10');

SELECT COUNT(*) AS total_vendas
FROM vendas;