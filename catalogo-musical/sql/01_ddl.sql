-- =========================================================
-- DDL — criação do banco, tabelas, PK, FK e constraints
-- =========================================================

-- Desenvolva sua solução abaixo.

-- ==========================================================
-- 01_ddl.sql — Criação da estrutura do banco Catálogo Musical
-- SGBD: MySQL 8.0.16+
-- ==========================================================

DROP DATABASE IF EXISTS catalogo_musical;
CREATE DATABASE catalogo_musical
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE catalogo_musical;

-- 1. Tabela ARTISTA
CREATE TABLE artista (
    id_artista INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    pais_origem VARCHAR(60) NOT NULL DEFAULT 'Brasil',
    ano_formacao INT NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT chk_artista_ano CHECK (ano_formacao >= 1900)
);

-- 2. Tabela GENERO
CREATE TABLE genero (
    id_genero INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(60) NOT NULL UNIQUE
);

-- 3. Tabela ALBUM
CREATE TABLE album (
    id_album INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL,
    ano_lancamento INT NOT NULL,
    tipo VARCHAR(30) NOT NULL DEFAULT 'Estudio',
    id_artista INT NOT NULL,
    CONSTRAINT chk_album_ano CHECK (ano_lancamento >= 1900),
    CONSTRAINT chk_album_tipo CHECK (tipo IN ('Estudio', 'Ao Vivo', 'EP', 'Coletanea')),
    CONSTRAINT fk_album_artista
        FOREIGN KEY (id_artista)
        REFERENCES artista(id_artista)
);

-- 4. Tabela FAIXA
CREATE TABLE faixa (
    id_faixa INT PRIMARY KEY AUTO_INCREMENT,
    numero_faixa INT NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    duracao_segundos INT NOT NULL,
    reproducoes INT NOT NULL DEFAULT 0,
    id_album INT NOT NULL,
    id_genero INT NOT NULL,
    CONSTRAINT chk_faixa_numero CHECK (numero_faixa > 0),
    CONSTRAINT chk_faixa_duracao CHECK (duracao_segundos > 0),
    CONSTRAINT chk_faixa_reproducoes CHECK (reproducoes >= 0),
    CONSTRAINT uq_album_numero_faixa UNIQUE (id_album, numero_faixa),
    CONSTRAINT fk_faixa_album
        FOREIGN KEY (id_album)
        REFERENCES album(id_album),
    CONSTRAINT fk_faixa_genero
        FOREIGN KEY (id_genero)
        REFERENCES genero(id_genero)
);