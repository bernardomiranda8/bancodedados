drop database if exists estadinho;
create database estadinho
    character set utf8mb4
    collate utf8mb4_unicode_ci;

use estadinho;


CREATE TABLE Evento (
    id_evento INT AUTO_INCREMENT PRIMARY KEY,
    nome_evento VARCHAR(100) NOT NULL,
    tipo_evento VARCHAR(30) NOT NULL,
    data_evento DATE NOT NULL
);

CREATE TABLE Torcedor (
    id_torcedor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(15) NOT NULL UNIQUE,
    cidade VARCHAR(50),
    rua VARCHAR(50),
    telefone VARCHAR(15)
);

CREATE TABLE Setor (
    id_setor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    capacidade INT NOT NULL
);

CREATE TABLE Lote (
    id_lote INT AUTO_INCREMENT PRIMARY KEY,
    id_evento INT NOT NULL,
    numero_lote INT NOT NULL,
    percentual DECIMAL(5,2) NOT NULL,
    quantidade_disponivel INT NOT NULL,
    CONSTRAINT fk_lote_evento FOREIGN KEY (id_evento) REFERENCES Evento(id_evento)
);

CREATE TABLE Ingresso (
    id_ingresso INT AUTO_INCREMENT PRIMARY KEY,
    id_evento INT NOT NULL,
    id_lote INT NOT NULL,
    id_torcedor INT NOT NULL,
    id_setor INT NOT NULL,
    tipo_ingresso VARCHAR(20) NOT NULL,
    valor_pago DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_ingresso_evento FOREIGN KEY (id_evento) REFERENCES Evento(id_evento),
    CONSTRAINT fk_ingresso_lote FOREIGN KEY (id_lote) REFERENCES Lote(id_lote),
    CONSTRAINT fk_ingresso_torcedor FOREIGN KEY (id_torcedor) REFERENCES Torcedor(id_torcedor),
    CONSTRAINT fk_ingresso_setor FOREIGN KEY (id_setor) REFERENCES Setor(id_setor)
);