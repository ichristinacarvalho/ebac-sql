use restaurante;

-- Preco superior a 30
SELECT nome, categoria
FROM produtos
WHERE preco > 30;

-- Clientes de antes de 1985
SELECT nome, telefone, data_nascimento
FROM clientes
WHERE data_nascimento < '1985-01-01';

-- Produtos que levam carne
SELECT id_produto, ingredientes
FROM info_produtos
WHERE ingredientes LIKE '%carne%';

-- Produtos e categorias em ordem alfabética
SELECT nome, categoria
FROM produtos
ORDER BY categoria ASC, nome ASC;

-- Produtos mais caros
SELECT nome, preco
FROM produtos
ORDER BY preco DESC
LIMIT 5;

-- Pratos na promocao
SELECT *
FROM produtos
WHERE categoria = 'Prato Principal'
LIMIT 2
OFFSET 5;

-- Backup
CREATE TABLE backup_pedidos AS SELECT * FROM pedidos; 