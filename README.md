# 🗄️ Exercícios de SQL – EBAC

Exercícios de banco de dados relacional com **MySQL**, desenvolvidos durante o curso **Desenvolvimento Full Stack da EBAC** (em andamento).

## 📂 Exercícios

| Pasta | O que tem |
|---|---|
| [restaurante](restaurante/) | Modelagem do banco de um restaurante: tabelas de funcionários, clientes, produtos, pedidos e informações dos produtos, com chaves primárias e estrangeiras. |
| [pedidos-restaurante](pedidos-restaurante/) | Manipulação de dados (DML) do restaurante: inserção de registros em lote (INSERT), consultas de verificação (SELECT), atualizações de registros (UPDATE) e exclusões (DELETE). |
| [consulta](consulta/) | Consultas de dados (DQL) do restaurante: filtros numéricos, de data e texto (`WHERE` e `LIKE`), ordenação múltipla (`ORDER BY`), paginação (`LIMIT` e `OFFSET`) e criação de tabela de backup (`CREATE TABLE AS SELECT`). |
| [condicional](condicional/) | Consultas condicionais do restaurante: operadores lógicos e de comparação (`AND`, `OR`, `!=`, `IN`, `BETWEEN` e `LIKE`), tratamento de valores nulos (`IS NULL` e `IFNULL`) e classificações condicionais com `IF`. |
| [agregacao](agregacao/) | Funções de agregação do restaurante: contagens totais e distintas (`COUNT` e `DISTINCT`), cálculos estatísticos (`AVG`, `ROUND`, `MIN` e `MAX`), ranking dos produtos mais caros e agrupamentos com filtro (`GROUP BY` e `HAVING`). |
| [multiplas_tabelas](multiplas_tabelas/) | Consultas em múltiplas tabelas do restaurante: junções entre tabelas (`INNER JOIN` e `LEFT JOIN`), identificação de clientes sem pedidos, contagem de pedidos por cliente e cálculo do valor total de cada pedido. |
| [consultas_avancadas](consultas_avancadas/) | Consultas avançadas e boas práticas no restaurante: criação e atualização de views (`CREATE OR REPLACE VIEW`), análise de plano de execução (`EXPLAIN`) e funções personalizadas (`CREATE FUNCTION`) para busca de ingredientes e comparação de pedidos com a média. |

## 🛠️ Ferramentas
- MySQL
- MySQL Workbench

## ▶️ Como executar
1. Abra o MySQL Workbench e conecte ao seu servidor MySQL.
2. Abra o arquivo `.sql` do exercício (**File → Open SQL Script**).
3. Execute o script inteiro com o ícone do raio ⚡.

---
Feito por **Isabella Christina** durante a formação Full Stack na EBAC.