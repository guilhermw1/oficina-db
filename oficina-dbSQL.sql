-- =====================================
-- CRIAÇÃO DO BANCO DE DADOS
-- =====================================
DROP DATABASE IF EXISTS OficinaDB;
CREATE DATABASE OficinaDB;
USE OficinaDB;

-- =====================================
-- TABELA CLIENTES
-- =====================================
CREATE TABLE Clientes (
    cliente_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    email VARCHAR(100),
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- =====================================
-- TABELA VEÍCULOS
-- =====================================
CREATE TABLE Veiculos (
    veiculo_id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    marca VARCHAR(50),
    modelo VARCHAR(50),
    ano INT,
    placa VARCHAR(10) UNIQUE,
    FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id)
);

-- =====================================
-- TABELA FUNCIONÁRIOS
-- =====================================
CREATE TABLE Funcionarios (
    funcionario_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50),
    salario DECIMAL(10,2),
    data_contratacao DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- =====================================
-- TABELA SERVIÇOS
-- =====================================
CREATE TABLE Servicos (
    servico_id INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(100),
    preco DECIMAL(10,2)
);

-- =====================================
-- TABELA ORDENS DE SERVIÇO
-- =====================================
CREATE TABLE Ordens_de_Servico (
    ordem_id INT AUTO_INCREMENT PRIMARY KEY,
    veiculo_id INT NOT NULL,
    funcionario_id INT NOT NULL,
    data_servico DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20),
    valor_total DECIMAL(10,2),
    FOREIGN KEY (veiculo_id) REFERENCES Veiculos(veiculo_id),
    FOREIGN KEY (funcionario_id) REFERENCES Funcionarios(funcionario_id)
);

-- =====================================
-- TABELA DETALHES DA ORDEM
-- =====================================
CREATE TABLE Ordem_Servico_Detalhes (
    ordem_id INT NOT NULL,
    servico_id INT NOT NULL,
    quantidade INT DEFAULT 1,
    preco_unitario DECIMAL(10,2),
    PRIMARY KEY (ordem_id, servico_id),
    FOREIGN KEY (ordem_id) REFERENCES Ordens_de_Servico(ordem_id),
    FOREIGN KEY (servico_id) REFERENCES Servicos(servico_id)
);

-- =====================================
-- INSERÇÃO DE DADOS DE TESTE
-- =====================================

-- Clientes
INSERT INTO Clientes (nome, telefone, email) VALUES
('João Silva', '123456789', 'joao@email.com'),
('Maria Souza', '987654321', 'maria@email.com');

-- Veículos
INSERT INTO Veiculos (cliente_id, marca, modelo, ano, placa) VALUES
(1, 'Fiat', 'Uno', 2015, 'ABC1234'),
(2, 'Volkswagen', 'Gol', 2018, 'XYZ5678');

-- Funcionários
INSERT INTO Funcionarios (nome, cargo, salario) VALUES
('Carlos Pereira', 'Mecânico', 2500.00),
('Ana Lima', 'Atendente', 1800.00);

-- Serviços
INSERT INTO Servicos (descricao, preco) VALUES
('Troca de óleo', 150.00),
('Alinhamento', 100.00),
('Balanceamento', 80.00);

-- Ordens de Serviço
INSERT INTO Ordens_de_Servico (veiculo_id, funcionario_id, status, valor_total) VALUES
(1, 1, 'Concluído', 230.00),
(2, 1, 'Pendente', 180.00);

-- Detalhes da Ordem
INSERT INTO Ordem_Servico_Detalhes (ordem_id, servico_id, quantidade, preco_unitario) VALUES
(1, 1, 1, 150.00),
(1, 2, 1, 80.00),
(2, 2, 1, 100.00),
(2, 3, 1, 80.00);
SELECT nome, telefone FROM Clientes;
SELECT * FROM Veiculos WHERE ano >= 2016;
SELECT o.ordem_id, SUM(d.quantidade * d.preco_unitario) AS valor_calculado
FROM Ordens_de_Servico o
JOIN Ordem_Servico_Detalhes d ON o.ordem_id = d.ordem_id
GROUP BY o.ordem_id;
SELECT nome, salario FROM Funcionarios ORDER BY salario DESC;
SELECT funcionario_id, SUM(valor_total) AS total_servicos
FROM Ordens_de_Servico
GROUP BY funcionario_id
HAVING SUM(valor_total) > 200;
SELECT c.nome AS cliente,
       v.marca, v.modelo, v.placa,
       o.data_servico,
       s.descricao AS servico,
       d.quantidade,
       (d.quantidade * d.preco_unitario) AS valor_servico
FROM Ordens_de_Servico o
JOIN Veiculos v ON o.veiculo_id = v.veiculo_id
JOIN Clientes c ON v.cliente_id = c.cliente_id
JOIN Ordem_Servico_Detalhes d ON o.ordem_id = d.ordem_id
JOIN Servicos s ON d.servico_id = s.servico_id
ORDER BY o.data_servico DESC;
