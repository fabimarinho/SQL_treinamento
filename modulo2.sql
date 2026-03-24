CREATE TABLE clientes (
    id INTERGER PRIMARY KEY,
    nome TEXT,
    cidade TEXT 
);

CREATE TABLE produtos (
    id INTERGER PRIMARY KEY,
    nome TEXT,
    preco REAL 
);

CREATE TABLE vendas (
    id INTERGER PRIMARY KEY,
    cliente_id INTEGER,
    produto_id INTEGER,
    quantidade INTEGER
);

-- INSERIR DADOS NO BANCO DE DADOS

INSERT INTO clientes (nome, cidade) VALUES
('Ana', 'Rio de Janeiro'),
('Carlos', 'São Paulo'),
('Marina', 'Belo Horizonte'),
('Pedro', 'Curitiba');


INSERT INTO produtos (nome, preco) VALUES
('Notebook', 3500),
('Mouse', 80),
('Teclado', 150),
('Monitor', 1200);

INSERT INTO vendas (cliente_id, produto_id, quantidade) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 2, 1),
(4, 4, 2);

-- FUNÇÃO DE AGREGAÇÃO: SUM, COUNT, AVG, MAX, MIN

-- Contar vendas:

SELECT COUNT (*) 
FROM vendas;

-- Exercicio: quantidade total de produtos vendidos? (SUM)

SELECT SUM(quantidade)
FROM vendas;

-- GROUP BY
-- Exercicio: quantidade vendida por produto:

SELECT produto_id, SUM(quantidade)
FROM vendas 
GROUP BY produto_id;

-- Exercicio: Mostrar cliente e produto comprado:
SELECT clientes.nome, produtos.nome
FROM vendas
JOIN clientes ON vendas.cliente_id = clientes.id
JOIN produtos ON vendas.produto_id = produtos.id;

-- Exercicio: Ordenar produtos pelo preço:

SELECT nome, preco
FROM produtos   
ORDER BY preco DESC;

-- Exercicio: Clientes que fizeram compras:
SELECT nome
FROM clientes
WHERE id IN (
    SELECT cliente_id
    FROM vendas
);

-- SUBCONSULTA CORRELACIONADA
-- -- Exercicio: Clientes que fizeram mais de uma compra:

SELECT nome
FROM clientes c
WHERE (
    SELECT COUNT(*)
    FROM vendas v
    WHERE v.cliente_id = c.id
) > 1;


-- -- CLIENTES COM MAIS DE UM PEDIDO:
-- SELECT nome
-- FROM clientes c
-- WHERE (
--     SELECT COUNT(*)
--     FROM vendas pedidos p
--     WHERE p.cliente_id = c.id
-- ) > 1;

-- Mostrar clientes:
SELECT nome
FROM clientes; 

-- Todas as colunas da tabela:
SELECT *
FROM clientes;

-- Mostrar produtos com preço maior que 200.
SELECT nome, preco
FROM produtos
WHERE preco > 200;