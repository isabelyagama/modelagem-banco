-- ==========================================================
-- 01_ddl.sql — Criação da estrutura do banco Eleição Fictícia
-- SGBD: MySQL 8.0.16+
-- ==========================================================

DROP DATABASE IF EXISTS eleicao_ficticia;
CREATE DATABASE eleicao_ficticia
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE eleicao_ficticia;

-- 1. Tabela CARGO
CREATE TABLE cargo (
    codigo_cargo INT PRIMARY KEY AUTO_INCREMENT,
    nome_cargo VARCHAR(80) NOT NULL UNIQUE,
    salario DECIMAL(10, 2) NOT NULL,
    numero_vagas INT NOT NULL UNIQUE,
    CONSTRAINT chk_cargo_salario CHECK (salario > 0),
    CONSTRAINT chk_cargo_vagas CHECK (numero_vagas >= 1)
);

-- 2. Tabela PARTIDO
CREATE TABLE partido (
    codigo_partido INT PRIMARY KEY AUTO_INCREMENT,
    sigla CHAR(5) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL UNIQUE,
    numero INT NOT NULL UNIQUE,
    CONSTRAINT chk_partido_numero CHECK (numero BETWEEN 100 AND 999)
);

-- 3. Tabela CANDIDATO
CREATE TABLE candidato (
    numero_candidato INT PRIMARY KEY,
    nome VARCHAR(120) NOT NULL UNIQUE,
    codigo_cargo INT NOT NULL,
    codigo_partido INT NOT NULL,
    CONSTRAINT chk_candidato_numero CHECK (numero_candidato > 0),
    CONSTRAINT fk_candidato_cargo
        FOREIGN KEY (codigo_cargo)
        REFERENCES cargo(codigo_cargo),
    CONSTRAINT fk_candidato_partido
        FOREIGN KEY (codigo_partido)
        REFERENCES partido(codigo_partido)
);

-- 4. Tabela ELEITOR
CREATE TABLE eleitor (
    titulo_eleitor VARCHAR(20) PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    zona_eleitoral CHAR(4) NOT NULL,
    sessao_eleitoral CHAR(4) NOT NULL
);

-- 5. Tabela VOTO (1 eleitor pode registar no máximo 1 voto)
CREATE TABLE voto (
    titulo_eleitor VARCHAR(20) PRIMARY KEY,
    numero_candidato INT NOT NULL,
    data_hora_voto DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_voto_eleitor
        FOREIGN KEY (titulo_eleitor)
        REFERENCES eleitor(titulo_eleitor),
    CONSTRAINT fk_voto_candidato
        FOREIGN KEY (numero_candidato)
        REFERENCES candidato(numero_candidato)
);