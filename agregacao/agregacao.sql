USE restaurante;

-- Calculando a quantidade de pedidos
SELECT COUNT(*) AS quantidade_pedidos -- Conta o número total de linhas e da um nome para a coluna de resultado
FROM pedidos;

-- Calculando a quantidade de clientes únicos
SELECT COUNT(DISTINCT id_cliente) AS clientes_unicos -- Conta quantos códigos de clientes diferentes aparecem nos registros
FROM pedidos;

-- Media de preços dos produtos
SELECT ROUND(AVG(preco), 2) AS media_preco -- AVG calcula a media e ROUND arredonda para 2 casas decimais
FROM produtos;

-- Mínimo e máximo de preço dos produtos
SELECT
    MIN(preco) AS preco_minimo,
    MAX(preco) AS preco_maximo
FROM produtos;

-- Produtos mais caros
SELECT nome, preco
FROM produtos
ORDER BY preco DESC -- Coloca em ordem decrescente, deixando os maiores preços no topo da lista
LIMIT 5;

-- Media dos preços dos produtos por categoria
SELECT categoria, ROUND(AVG(preco), 2) AS media_precos
FROM produtos
GROUP BY categoria;

-- Fornecedor e quantidade de produtos
SELECT fornecedor, COUNT(*) AS quantidade_produtos
FROM info_produtos
GROUP BY fornecedor;

-- Fornecedores com mais de um produto cadastrado
SELECT fornecedor, COUNT(*) AS quantidade_produtos
FROM info_produtos
GROUP BY fornecedor
HAVING COUNT(*) > 1; -- Mantém no resultado apenas os fornecedores cuja contagem seja maior que 1 

-- Clientes que realizaram somente um pedido
SELECT id_cliente, COUNT(*) AS pedidos_cliente
FROM pedidos
GROUP BY id_cliente
HAVING COUNT(*) = 1;