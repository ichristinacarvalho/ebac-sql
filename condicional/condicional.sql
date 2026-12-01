USE restaurante;

-- Pedidos do funcionário 4 pendentes
SELECT *
FROM pedidos
WHERE id_funcionario = 4 AND status = 'Pendente';

-- Pedidos pendentes
SELECT *
FROM pedidos
WHERE status != 'Concluído';

-- Produtos específicos
SELECT *
FROM pedidos
WHERE id_produto IN (1, 3, 5, 7, 8);

-- Clientes com a letra C
SELECT *
FROM clientes
WHERE nome LIKE 'c%';

-- Produtos com carne e frango
SELECT *
FROM info_produtos
WHERE ingredientes LIKE '%carne%' 
   OR ingredientes LIKE '%frango%';

-- Produtos com preço entre 20 e 30
SELECT *
FROM produtos
WHERE preco BETWEEN 20 AND 30;

-- Atualizando o pedido
UPDATE pedidos
SET status = NULL
WHERE id_pedido = 6;

-- Pedidos com status NULL
SELECT *
FROM pedidos
WHERE status IS NULL;

-- Pedidos cancelados
SELECT id_pedido, IFNULL(status, 'Cancelado') AS status
FROM pedidos;

-- Funcionarios
SELECT nome, cargo, salario,
    IF(salario > 3000, 'Acima da média', 'Abaixo da média') AS media_salario
FROM funcionarios;