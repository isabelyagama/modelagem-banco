-- ==========================================================
-- 02_dml.sql — Massa de dados fictícia e testes de DML
-- ==========================================================

USE eleicao_ficticia;

-- 1. Inserção de Cargos (fictícios)
INSERT INTO cargo (nome_cargo, salario, numero_vagas) VALUES
    ('Guardiao de Trilhas', 12500.00, 1),
    ('Curador de Nuvens', 14800.00, 2),
    ('Gestor de Jardins', 16200.00, 3),
    ('Conselheiro de Portais', 18900.00, 4);

-- 2. Inserção de Partidos (fictícios)
INSERT INTO partido (sigla, nome, numero) VALUES
    ('LFI01', 'Liga Ficticia de Inovacao', 901),
    ('ASV02', 'Alianca Solar Verde', 902),
    ('MUC03', 'Movimento Urbano Criativo', 903),
    ('FNC04', 'Frente Nova Cultura', 904),
    ('UHA05', 'Uniao Horizonte Aberto', 905),
    ('RCD06', 'Rede Cidada Digital', 906);

-- 3. Inserção de Candidatos (fictícios)
INSERT INTO candidato (numero_candidato, nome, codigo_cargo, codigo_partido) VALUES
    (90101, 'Candidato Ficticio Alpha', 1, 1),
    (90201, 'Candidato Ficticio Beta', 1, 2),
    (90301, 'Candidato Ficticio Gama', 1, 3),
    (90102, 'Candidato Ficticio Delta', 2, 1),
    (90402, 'Candidato Ficticio Epsilon', 2, 4),
    (90502, 'Candidato Ficticio Zeta', 2, 5),
    (90203, 'Candidato Ficticio Eta', 3, 2),
    (90303, 'Candidato Ficticio Theta', 3, 3),
    (90603, 'Candidato Ficticio Iota', 3, 6),
    (90404, 'Candidato Ficticio Kappa', 4, 4),
    (90504, 'Candidato Ficticio Lambda', 4, 5),
    (90604, 'Candidato Ficticio Omega', 4, 6);

-- 4. Inserção de Eleitores (20 registos fictícios)
INSERT INTO eleitor (titulo_eleitor, nome, zona_eleitoral, sessao_eleitoral) VALUES
    ('FICT-TIT-0001', 'Eleitor Ficticio 01', 'Z001', 'S010'),
    ('FICT-TIT-0002', 'Eleitor Ficticio 02', 'Z001', 'S010'),
    ('FICT-TIT-0003', 'Eleitor Ficticio 03', 'Z001', 'S011'),
    ('FICT-TIT-0004', 'Eleitor Ficticio 04', 'Z001', 'S011'),
    ('FICT-TIT-0005', 'Eleitor Ficticio 05', 'Z002', 'S020'),
    ('FICT-TIT-0006', 'Eleitor Ficticio 06', 'Z002', 'S020'),
    ('FICT-TIT-0007', 'Eleitor Ficticio 07', 'Z002', 'S021'),
    ('FICT-TIT-0008', 'Eleitor Ficticio 08', 'Z002', 'S021'),
    ('FICT-TIT-0009', 'Eleitor Ficticio 09', 'Z003', 'S030'),
    ('FICT-TIT-0010', 'Eleitor Ficticio 10', 'Z003', 'S030'),
    ('FICT-TIT-0011', 'Eleitor Ficticio 11', 'Z003', 'S031'),
    ('FICT-TIT-0012', 'Eleitor Ficticio 12', 'Z003', 'S031'),
    ('FICT-TIT-0013', 'Eleitor Ficticio 13', 'Z004', 'S040'),
    ('FICT-TIT-0014', 'Eleitor Ficticio 14', 'Z004', 'S040'),
    ('FICT-TIT-0015', 'Eleitor Ficticio 15', 'Z004', 'S041'),
    ('FICT-TIT-0016', 'Eleitor Ficticio 16', 'Z004', 'S041'),
    ('FICT-TIT-0017', 'Eleitor Ficticio 17', 'Z005', 'S050'),
    ('FICT-TIT-0018', 'Eleitor Ficticio 18', 'Z005', 'S050'),
    ('FICT-TIT-0019', 'Eleitor Ficticio 19', 'Z005', 'S051'),
    ('FICT-TIT-0020', 'Eleitor Ficticio 20', 'Z005', 'S051');

-- 5. Inserção de Votos (17 votos registados; 3 eleitores abstiveram-se)
INSERT INTO voto (titulo_eleitor, numero_candidato, data_hora_voto) VALUES
    ('FICT-TIT-0001', 90101, '2026-10-04 08:15:00'),
    ('FICT-TIT-0002', 90101, '2026-10-04 08:22:10'),
    ('FICT-TIT-0003', 90201, '2026-10-04 09:05:30'),
    ('FICT-TIT-0004', 90101, '2026-10-04 09:40:00'),
    ('FICT-TIT-0005', 90102, '2026-10-04 10:12:45'),
    ('FICT-TIT-0006', 90402, '2026-10-04 10:30:00'),
    ('FICT-TIT-0007', 90402, '2026-10-04 11:00:15'),
    ('FICT-TIT-0008', 90203, '2026-10-04 11:25:00'),
    ('FICT-TIT-0009', 90203, '2026-10-04 12:10:20'),
    ('FICT-TIT-0010', 90303, '2026-10-04 13:05:00'),
    ('FICT-TIT-0011', 90603, '2026-10-04 13:45:10'),
    ('FICT-TIT-0012', 90404, '2026-10-04 14:15:00'),
    ('FICT-TIT-0013', 90404, '2026-10-04 14:50:40'),
    ('FICT-TIT-0014', 90504, '2026-10-04 15:20:00'),
    ('FICT-TIT-0015', 90604, '2026-10-04 15:55:12'),
    ('FICT-TIT-0016', 90101, '2026-10-04 16:10:00'),
    ('FICT-TIT-0017', 90404, '2026-10-04 16:40:33');

-- 6. Teste de UPDATE (atualizando a secção eleitoral de um eleitor fictício)
UPDATE eleitor
SET sessao_eleitoral = 'S099'
WHERE titulo_eleitor = 'FICT-TIT-0001';

-- 7. Teste de INSERT seguido de DELETE (registo exclusivamente de teste sem votos associados)
INSERT INTO candidato (numero_candidato, nome, codigo_cargo, codigo_partido)
VALUES (99999, 'Candidato Temporario Teste', 1, 1);

DELETE FROM candidato
WHERE numero_candidato = 99999;