USE restaurante;

-- Junção entre ids de produtos das tabelas produto e info produtos
SELECT p.id_produto, p.nome, p.descricao, ip.ingredientes
FROM produtos p 
INNER JOIN info_produtos ip 
    ON p.id_produto = ip.id_produto;

-- Junção entre os ids dos clientes das tabelas pedidos e clientes
SELECT pd.id_pedido, pd.quantidade, pd.data_pedido, c.nome, c.email
FROM pedidos pd 
INNER JOIN clientes c
    ON pd.id_cliente = c.id_cliente;

-- Junção entre pedidos, clientes e funcionarios
SELECT 
pd.id_pedido, 
pd.quantidade, 
pd.data_pedido, 
c.nome AS nome_cliente, 
c.email, 
f.nome AS nome_funcionario
FROM pedidos pd
INNER JOIN clientes c 
    ON pd.id_cliente = c.id_cliente
INNER JOIN funcionarios f 
    ON pd.id_funcionario = f.id_funcionario;

-- Junção dos pedidos, clientes, funcionários e produtos
SELECT 
pd.id_pedido, 
pd.quantidade, 
pd.data_pedido, 
c.nome AS nome_cliente, 
c.email, 
f.nome AS nome_funcionario, 
p.nome AS nome_produto, 
p.preco
FROM pedidos pd
INNER JOIN clientes c 
    ON pd.id_cliente = c.id_cliente
INNER JOIN funcionarios f 
    ON pd.id_funcionario = f.id_funcionario
INNER JOIN produtos p 
    ON pd.id_produto = p.id_produto;

-- Clientes com o status pendente
SELECT c.nome
FROM clientes c
INNER JOIN pedidos pd 
    ON c.id_cliente = pd.id_cliente
WHERE pd.status = 'Pendente'
ORDER BY pd.id_pedido DESC;

-- Clientes sem pedidos
SELECT c.*
FROM clientes c 
LEFT JOIN pedidos pd 
    ON c.id_cliente = pd.id_cliente
WHERE pd.id_pedido IS NULL;

-- Total de pedido dos clientes
SELECT 
c.nome,
COUNT(pd.id_pedido) AS total_pedidos
FROM clientes c 
LEFT JOIN pedidos pd -- LEFT aparece até os clientes com 0 pedidos, enquanto o INNER aparece somente quem já realizou algum pedido
    ON c.id_cliente = pd.id_cliente
GROUP BY c.id_cliente, c.nome;

-- Preço total dos pedidos
SELECT
pd.id_pedido,
(pd.quantidade * p.preco) AS preco_total
FROM pedidos pd 
INNER JOIN produtos p 
    ON pd.id_produto = p.id_produto;