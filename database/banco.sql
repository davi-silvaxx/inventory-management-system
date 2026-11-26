CREATE DATABASE IF NOT EXISTS estoque_db;

USE estoque_db;

-- Tabela de usuários
CREATE TABLE Usuarios (
    IdUsuario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    senha VARCHAR(255) NOT NULL
);

-- Tabela de produtos
CREATE TABLE Produtos (
    IdProduto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10, 2) NOT NULL,
    quantidade INT NOT NULL DEFAULT 0
);

-- Tabela de movimentações
CREATE TABLE Movimentacoes (
    IdMovi INT AUTO_INCREMENT PRIMARY KEY,
    IdProduto INT NOT NULL,
    FOREIGN KEY (IdProduto) REFERENCES Produtos(IdProduto),
    tipo ENUM('entrada','saida') NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    data_movi DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Produtos iniciais
INSERT INTO Produtos (nome, descricao, preco, quantidade) VALUES
('Teclado', 'Teclado mecanico com led', 280, 20),
('Mouse', 'Mouse gamer sem fio', 190, 35),
('Monitor', 'Monitor tela curva 30 polegadas', 750, 12),
('Headset', 'Headset gamer sem fio', 200, 18),
('Notebook', 'Notebook i5', 3500, 5);
