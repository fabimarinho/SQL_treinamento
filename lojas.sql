CREATE TABLE clientes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT,
    cidade TEXT 
);

CREATE TABLE produtos (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome TEXT,
    preco REAL 
);

CREATE TABLE vendas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    cliente_id INTEGER,
    produto_id INTEGER,
    quantidade INTEGER,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id),
    FOREIGN KEY (produto_id) REFERENCES produtos(id)
);


INSERT INTO clientes (nome, cidade) VALUES
('Ana', 'Rio de Janeiro'),
('Carlos', 'São Paulo'),
('Marina', 'Belo Horizonte'),
('Pedro', 'Curitiba'),
('João', 'Rio de Janeiro'),
('Lucas', 'São Paulo');

INSERT INTO produtos (nome, preco) VALUES
('Notebook', 3500),
('Mouse', 80),
('Teclado', 150),
('Monitor', 1200),
('Celular', 2500),
('Headset', 300);

INSERT INTO vendas (cliente_id, produto_id, quantidade) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 2, 1),
(4, 4, 2),
(5, 5, 1),
(6, 6, 3),
(2, 1, 1),
(3, 4, 1);


-- Nível 1 (FUNDAMENTOS)

-- 1. Mostrar todos os clientes
SELECT * FROM clientes;

-- 2. Mostrar apenas nomes dos clientes
SELECT nome FROM clientes;

-- 3. Mostrar produtos com menor preço > 500
SELECT nome, preco FROM produtos WHERE preco > 500;

-- 4. Mostrar produtos com preço < 200
SELECT nome, preco FROM produtos WHERE preco < 200;

-- 5. Mostrar clientes que moram no 'Rio de Janeiro'
SELECT * FROM clientes WHERE cidade = 'Rio de Janeiro'; 

-- 6. Mostrar clientes que não são de  'São Paulo'
SELECT * FROM clientes WHERE cidade != 'São Paulo';

-- 7. Mostrar produtos entre 100 e 1000
SELECT nome, preco FROM produtos WHERE preco BETWEEN 100 AND 1000;

-- 8. Mostrar produtos em preço 80, 150 ou 300
SELECT nome, preco FROM produtos WHERE preco IN (80, 150, 300);

-- 9. Mostrar clientes cujo nome começa com a letra 'A'
SELECT * FROM clientes WHERE nome LIKE 'A%';

-- 10. Mostrar clientes cujo nome termina com a letra 'o'
SELECT * FROM clientes WHERE nome LIKE '%o';

-- Nível 2 (ORDENAÇÃO)

-- 11. Ordenar clientes por nome
SELECT * FROM clientes ORDER BY nome;

-- 12. Ordenar produtos por preço (crescente)
SELECT * FROM produtos ORDER BY preco ASC;

-- 13. Ordenar produtos por preço (decrescente)
SELECT * FROM produtos ORDER BY preco DESC;

-- 14. Mostrar preço mínimo dos produtos
SELECT MIN(preco) AS preco_minimo FROM produtos;

-- 15. Mostrar preço máximo dos produtos
SELECT MAX(preco) AS preco_maximo FROM produtos;

-- 16. Somar todos os preços dos produtos
SELECT SUM(preco) AS soma_precos FROM produtos;

-- 17. Contar quantas vendas existem
SELECT COUNT(*) AS total_vendas FROM vendas;

-- Nível 3 (AGREGAÇÃO)
-- 18. Contar total de clientes
SELECT COUNT(*) AS total_clientes FROM clientes;

-- 19. Contar total de produtos
SELECT COUNT(*) AS total_produtos FROM produtos;

-- Contar total de vendas
SELECT COUNT(*) AS total_vendas FROM vendas;

-- 21. Calcular preço médio dos produtos
SELECT AVG(preco) AS preco_medio FROM produtos;

-- 22. Contar quantos clientes moram em cada cidade
SELECT cidade, COUNT(*) AS total_clientes FROM clientes GROUP BY cidade;

-- Nível 4 (join)

-- 23. Mostrar vendas com nome do cliente e nome do produto
SELECT v.id, c.nome AS cliente, p.nome AS produto, v.quantidade
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id;

-- 24.  Mostrar total gasto por cada cliente
SELECT c.nome AS cliente, SUM(p.preco * v.quantidade) AS total_gasto
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id
GROUP BY c.nome;

-- 25. Mostrar cliente + id da venda
SELECT c.nome AS cliente, v.id AS venda_id
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id;

-- 26. Mostrar todas as vendas com nomes (sem IDs)
SELECT c.nome AS cliente, p.nome AS produto, v.quantidade
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id;

-- 27. Mostrar total gasto por cada cliente (sem IDs)
SELECT c.nome AS cliente, SUM(p.preco * v.quantidade) AS total_gasto 
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id
GROUP BY c.nome;

-- 28. Mostrar clientes que compraram "Notebook"
SELECT c.nome AS cliente
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id
WHERE p.nome = 'Notebook';

-- 5 Nível  (Group by)

-- 29. Quantidade de vendas por cliente
SELECT c.nome AS cliente, COUNT(*) AS total_vendas
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
GROUP BY c.nome;

-- 30. Quantidade de vendas por produto
SELECT p.nome AS produto, COUNT(*) AS total_vendas
FROM vendas v
JOIN produtos p ON v.produto_id = p.id
GROUP BY p.nome;

-- 31. Total comprado por cliente (soma quantidade * preço)
SELECT c.nome AS cliente, SUM(v.quantidade * p.preco) AS total_comprado
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id
GROUP BY c.nome;

-- 32. Média de compras por cliente
SELECT c.nome AS cliente, AVG(v.quantidade * p.preco) AS media_compras
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id
GROUP BY c.nome;

-- 33. Produto mais vendido (quantidade total)
SELECT p.nome AS produto, SUM(v.quantidade) AS total_vendido
FROM vendas v
JOIN produtos p ON v.produto_id = p.id
GROUP BY p.nome
ORDER BY total_vendido DESC
LIMIT 1;

-- 34. Quantidade de clientes por cidade
SELECT c.cidade, COUNT(DISTINCT c.id) AS total_clientes
FROM clientes c
GROUP BY c.cidade;

-- 35. Total de vendas por cidade
SELECT c.cidade, SUM(v.quantidade * p.preco) AS total_vendas
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id
GROUP BY c.cidade;

-- 36 Mostrar vendas com preço do produto
SELECT v.id, c.nome AS cliente, p.nome AS produto, v.quantidade, p.preco
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id;

-- Nível 6 (Having)
-- 37. clientes com mais de 1 compra
SELECT c.nome AS cliente, COUNT(*) AS total_vendas
FROM vendas v   
JOIN clientes c ON v.cliente_id = c.id
GROUP BY c.nome
HAVING COUNT(*) > 1;

-- 38. produtos vendidos mais de 2 vezes
SELECT p.nome AS produto, SUM(v.quantidade) AS total_vendido    
FROM vendas v
JOIN produtos p ON v.produto_id = p.id
GROUP BY p.nome
HAVING SUM(v.quantidade) > 2;

--Nível 7(Subconsultas)
-- 39. clientes que compraram o produto mais caro
SELECT c.nome AS cliente
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id
WHERE p.preco = (SELECT MAX(preco) FROM produtos);

-- 40. produtos que nunca foram vendidos
SELECT nome AS produto
FROM produtos p
WHERE p.id NOT IN (SELECT DISTINCT v.produto_id FROM vendas v);

-- 41. clientes que gastaram mais que a média de gastos
SELECT c.nome AS cliente, SUM(v.quantidade * p.preco) AS total_gasto
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id
GROUP BY c.nome
HAVING SUM(v.quantidade * p.preco) > (SELECT AVG(total) FROM (SELECT SUM(quantidade * preco) AS total FROM vendas GROUP BY cliente_id) AS medias);

-- 42. cliente que fez a compra mais cara
SELECT c.nome AS cliente, MAX(v.quantidade * p.preco) AS compra_maiscara
FROM vendas v
JOIN clientes c ON v.cliente_id = c.id
JOIN produtos p ON v.produto_id = p.id
GROUP BY c.nome;

-- 43. produtos mais vendido usando a subconsulta
SELECT p.nome AS produto, SUM(v.quantidade) AS total_vendido
FROM vendas v
JOIN produtos p ON v.produto_id = p.id
GROUP BY p.nome
HAVING SUM(v.quantidade) = (SELECT MAX(total) FROM (SELECT SUM(quantidade) AS total FROM vendas GROUP BY produto_id) AS subconsulta);

