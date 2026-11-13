CREATE DATABASE IF NOT EXISTS restaurante;
use restaurante;

-- Criando a tabela dos funcionarios
CREATE TABLE funcionarios(

    id_funcionario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255),
    cpf VARCHAR(14),
    data_nascimento DATE,
    endereco VARCHAR(255),
    telefone VARCHAR(15),
    email VARCHAR(100),
    cargo VARCHAR(100),
    salario DECIMAL(10,2),
    data_admissao DATE 
);

-- Criando a tabela dos clientes
CREATE TABLE clientes(

id_cliente INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(255),
cpf VARCHAR(14),
data_nascimento DATE,
endereco VARCHAR(255),
telefone VARCHAR(15),
email VARCHAR(100),
data_cadastro DATE
);

-- Criando a tabela dos produtos
CREATE TABLE produtos(

id_produto INT PRIMARY KEY AUTO_INCREMENT,
nome VARCHAR(255),
descricao TEXT,
preco DECIMAL(10,2),
categoria VARCHAR(100)
);

-- Criando a tabela dos pedidos
CREATE TABLE pedidos(

id_pedido INT PRIMARY KEY AUTO_INCREMENT,
id_cliente INT,
FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente),
id_funcionario INT, 
FOREIGN KEY (id_funcionario) REFERENCES funcionarios (id_funcionario),
id_produto INT, 
FOREIGN KEY (id_produto) REFERENCES produtos (id_produto),
quantidade INT,
preco DECIMAL(10,2),
data_pedido DATE,
status VARCHAR(50)
);

-- Criando a tabela dos pedidos
CREATE TABLE info_produtos(

id_info INT PRIMARY KEY AUTO_INCREMENT,
id_produto INT, 
FOREIGN KEY (id_produto) REFERENCES produtos (id_produto),
ingredientes TEXT,
fornecedor VARCHAR(255)
);