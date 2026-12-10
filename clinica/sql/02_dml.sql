-- ==========================================================
-- 02_dml.sql — Massa de dados fictícia e testes de DML
-- ==========================================================

USE clinica_medica;

-- 1. Inserção de Especialidades
INSERT INTO especialidade (nome) VALUES
    ('Cardiologia'),
    ('Dermatologia'),
    ('Ortopedia'),
    ('Pediatria'),
    ('Clinica Geral');

-- 2. Inserção de Médicos (dados fictícios)
INSERT INTO medico (nome, crm, telefone, email, ativo, id_especialidade) VALUES
    ('Dr. Henrique Vasconcelos', 'CRM-FICT-0101', 'TEL-FICT-9101', 'henrique.vasconcelos@clinicafict.com', TRUE, 1),
    ('Dra. Beatriz Nogueira', 'CRM-FICT-0102', 'TEL-FICT-9102', 'beatriz.nogueira@clinicafict.com', TRUE, 2),
    ('Dr. Rafael Monteiro', 'CRM-FICT-0103', 'TEL-FICT-9103', 'rafael.monteiro@clinicafict.com', TRUE, 3),
    ('Dra. Camila Rezende', 'CRM-FICT-0104', 'TEL-FICT-9104', 'camila.rezende@clinicafict.com', TRUE, 4),
    ('Dr. Thiago Alencar', 'CRM-FICT-0105', 'TEL-FICT-9105', 'thiago.alencar@clinicafict.com', TRUE, 5),
    ('Dra. Mariana Peixoto', 'CRM-FICT-0106', 'TEL-FICT-9106', 'mariana.peixoto@clinicafict.com', FALSE, 1);

-- 3. Inserção de Pacientes (dados fictícios)
INSERT INTO paciente (nome, cpf, data_nascimento, telefone, convenio) VALUES
    ('Lucas Andrade', 'FICT-CPF-001', '1988-04-12', 'TEL-FICT-8001', 'Saude Plus'),
    ('Fernanda Costa', 'FICT-CPF-002', '1995-09-23', 'TEL-FICT-8002', 'Particular'),
    ('Gabriel Martins', 'FICT-CPF-003', '1979-11-05', 'TEL-FICT-8003', 'Vida Total'),
    ('Juliana Rocha', 'FICT-CPF-004', '2016-02-18', 'TEL-FICT-8004', 'Saude Plus'),
    ('Mateus Oliveira', 'FICT-CPF-005', '1991-07-30', 'TEL-FICT-8005', 'Particular'),
    ('Patrícia Lima', 'FICT-CPF-006', '1983-12-14', 'TEL-FICT-8006', 'Bem Estar'),
    ('Pedro Henrique Dias', 'FICT-CPF-007', '2019-06-09', 'TEL-FICT-8007', 'Vida Total'),
    ('Renata Teixeira', 'FICT-CPF-008', '1967-03-27', 'TEL-FICT-8008', 'Particular');

-- 4. Inserção de Consultas (dados fictícios)
INSERT INTO consulta (data_hora, valor, status, observacoes, id_medico, id_paciente) VALUES
    ('2026-11-10 08:30:00', 350.00, 'Realizada', 'Check-up cardiologico anual', 1, 1),
    ('2026-11-10 09:30:00', 350.00, 'Realizada', 'Avaliacao de pressao arterial', 1, 8),
    ('2026-11-11 10:00:00', 280.00, 'Realizada', 'Consulta dermatologica de rotina', 2, 2),
    ('2026-11-11 11:00:00', 280.00, 'Cancelada', 'Paciente solicitou remarcacao', 2, 6),
    ('2026-11-12 14:00:00', 320.00, 'Realizada', 'Dor lombar apos atividade fisica', 3, 3),
    ('2026-11-12 15:00:00', 320.00, 'Realizada', 'Retorno avaliacao de raio-x', 3, 5),
    ('2026-11-13 09:00:00', 250.00, 'Realizada', 'Acompanhamento pediatrico semestral', 4, 4),
    ('2026-11-13 10:00:00', 250.00, 'Realizada', 'Consulta pediatrica de rotina', 4, 7),
    ('2026-11-14 08:00:00', 200.00, 'Realizada', 'Exames laboratoriais gerais', 5, 2),
    ('2026-11-14 09:00:00', 200.00, 'Realizada', 'Avaliacao clinica pre-operatoria', 5, 6),
    ('2026-12-10 08:30:00', 350.00, 'Agendada', 'Retorno com eletrocardiograma', 1, 3),
    ('2026-12-10 10:00:00', 350.00, 'Agendada', 'Primeira consulta cardiologica', 1, 5),
    ('2026-12-11 14:30:00', 280.00, 'Agendada', 'Retorno tratamento de pele', 2, 2),
    ('2026-12-12 16:00:00', 320.00, 'Agendada', 'Avaliacao de joelho', 3, 1),
    ('2026-12-13 11:00:00', 250.00, 'Agendada', 'Retorno pediatrico', 4, 4),
    ('2026-12-14 09:30:00', 200.00, 'Cancelada', 'Cancelamento previo pelo convenio', 5, 8);

-- 5. Teste de UPDATE (atualizando status e observação de uma consulta agendada)
UPDATE consulta
SET status = 'Realizada',
    observacoes = 'Atendimento concluido sem intercorrencias'
WHERE id_consulta = 11;

-- 6. Teste de INSERT seguido de DELETE (registro exclusivamente de teste)
INSERT INTO especialidade (nome) VALUES ('Especialidade Temporaria Teste');
DELETE FROM especialidade WHERE nome = 'Especialidade Temporaria Teste';