-- ==========================================================
-- 01_ddl.sql — Criação da estrutura do banco Clínica Médica
-- SGBD: MySQL 8.0.16+
-- ==========================================================

DROP DATABASE IF EXISTS clinica_medica;
CREATE DATABASE clinica_medica
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE clinica_medica;

-- 1. Tabela ESPECIALIDADE
CREATE TABLE especialidade (
    id_especialidade INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(80) NOT NULL UNIQUE
);

-- 2. Tabela MEDICO
CREATE TABLE medico (
    id_medico INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    crm VARCHAR(25) NOT NULL UNIQUE,
    telefone VARCHAR(25) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    id_especialidade INT NOT NULL,
    CONSTRAINT fk_medico_especialidade
        FOREIGN KEY (id_especialidade)
        REFERENCES especialidade(id_especialidade)
);

-- 3. Tabela PACIENTE
CREATE TABLE paciente (
    id_paciente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    cpf VARCHAR(20) NOT NULL UNIQUE,
    data_nascimento DATE NOT NULL,
    telefone VARCHAR(25) NOT NULL,
    convenio VARCHAR(60) NOT NULL DEFAULT 'Particular'
);

-- 4. Tabela CONSULTA
CREATE TABLE consulta (
    id_consulta INT PRIMARY KEY AUTO_INCREMENT,
    data_hora DATETIME NOT NULL,
    valor DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Agendada',
    observacoes VARCHAR(255),
    id_medico INT NOT NULL,
    id_paciente INT NOT NULL,
    CONSTRAINT chk_consulta_valor CHECK (valor >= 0),
    CONSTRAINT chk_consulta_status CHECK (status IN ('Agendada', 'Realizada', 'Cancelada')),
    CONSTRAINT uq_medico_data_hora UNIQUE (id_medico, data_hora),
    CONSTRAINT fk_consulta_medico
        FOREIGN KEY (id_medico)
        REFERENCES medico(id_medico),
    CONSTRAINT fk_consulta_paciente
        FOREIGN KEY (id_paciente)
        REFERENCES paciente(id_paciente)
);