CREATE TABLE clientes (
id INTEGER PRIMARY KEY,
nome TEXT,
cidade TEXT);

CREATE TABLE produtos (
id INTEGER PRIMARY KEY,
nome TEXT,
preco REAL
);

CREATE TABLE pedidos(
id INTEGER PRIMARY KEY,
cliente_id INTEGER,
data TEXT,
FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE itens_pedido (
id INTEGER PRIMARY KEY,
pedido_id INTEGER,
produto_id INTEGER, 
quantidade INTEGER,
FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

INSERT INTO clientes (nome, cidade) VALUES
('Ana', 'Rio de Janeiro'),
('Carlos', 'São Paulo'),
('Marina', 'Belo Horizonte');

INSERT INTO produtos (nome, preco) VALUES
('Notebook', 3500),
('Mouse', 80),
('Teclado', 150);

INSERT INTO pedidos (cliente_id, data) VALUES
(1, '2024-01-10'),
(2, '2024-01-12'),
(1, '2024-01-15');

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 2, 1);
-- SELECT * FROM clientes;

-- SELECT * 
-- FROM produtos
-- WHERE preco > 100;

-- Aprendendo JOIN (MUITO IMPORTANTE)
-- Mostrar cliente + pedido

SELECT pedidos.id, produtos.nome, itens_pedido.quantidade
FROM itens_pedido
JOIN produtos
ON itens_pedido.produto_id = produtos.id
JOIN pedidos
ON itens_pedido.pedido_id = pedidos.id;

-- FUNÇÕES DE AGREGAÇÃO
-- Total de itens vendidos por produto:

SELECT produtos.nome, SUM(itens_pedido.quantidade)
FROM itens_pedido
JOIN produtos
ON itens_pedido.produto_id = produtos.id
GROUP BY produtos.nome;

