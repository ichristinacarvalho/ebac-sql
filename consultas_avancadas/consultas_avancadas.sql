USE restaurante;

-- View resumo_pedido
CREATE OR REPLACE VIEW resumo_pedido AS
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

-- Total de pedidos (calculado na consulta)
SELECT 
    id_pedido, 
    nome_cliente, 
    (quantidade * preco) AS total
FROM resumo_pedido;

-- Atualização da view adicionando o campo total
CREATE OR REPLACE VIEW resumo_pedido AS
SELECT 
    pd.id_pedido, 
    pd.quantidade, 
    pd.data_pedido, 
    c.nome AS nome_cliente, 
    c.email, 
    f.nome AS nome_funcionario, 
    p.nome AS nome_produto, 
    p.preco,
    (pd.quantidade * p.preco) AS total
FROM pedidos pd
INNER JOIN clientes c 
    ON pd.id_cliente = c.id_cliente
INNER JOIN funcionarios f 
    ON pd.id_funcionario = f.id_funcionario
INNER JOIN produtos p 
    ON pd.id_produto = p.id_produto;

-- Consulta usando o novo campo total da view
SELECT 
    id_pedido, 
    nome_cliente, 
    total
FROM resumo_pedido;

-- Repetição da consulta com EXPLAIN
EXPLAIN SELECT 
    id_pedido, 
    nome_cliente, 
    total
FROM resumo_pedido;

-- Função para buscar ingredientes
DELIMITER %%
DROP FUNCTION IF EXISTS `restaurante`.`BuscaIngredientesProduto`%%
CREATE FUNCTION `restaurante`.`BuscaIngredientesProduto`(id_prod INT)
RETURNS TEXT
SQL SECURITY DEFINER
READS SQL DATA
BEGIN
    DECLARE lista_ingredientes TEXT;
    
    SELECT ingredientes INTO lista_ingredientes
    FROM info_produtos
    WHERE id_produto = id_prod;
    
    RETURN lista_ingredientes;
END%%
DELIMITER ;

-- Executando a função para o produto 10
SELECT `restaurante`.`BuscaIngredientesProduto`(10);

-- Função para comparar o total do pedido com a média
DELIMITER %%
DROP FUNCTION IF EXISTS `restaurante`.`mediaPedido`%%
CREATE FUNCTION `restaurante`.`mediaPedido`(id_ped INT)
RETURNS VARCHAR(50)
SQL SECURITY DEFINER
READS SQL DATA
BEGIN
    DECLARE total_pedido DECIMAL(10, 2);
    DECLARE media_geral DECIMAL(10, 2);
    DECLARE resultado VARCHAR(50);

    SELECT total INTO total_pedido
    FROM resumo_pedido
    WHERE id_pedido = id_ped;

    SELECT AVG(total) INTO media_geral
    FROM resumo_pedido;

    IF total_pedido > media_geral THEN
        SET resultado = 'Acima da média';
    ELSEIF total_pedido < media_geral THEN
        SET resultado = 'Abaixo da média';
    ELSE
        SET resultado = 'Igual à média';
    END IF;

    RETURN resultado;
END%%
DELIMITER ;

-- Executando a função para os pedidos 5 e 6
SELECT `restaurante`.`mediaPedido`(5);
SELECT `restaurante`.`mediaPedido`(6);