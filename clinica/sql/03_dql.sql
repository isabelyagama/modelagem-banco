-- ==========================================================
-- 03_dql.sql — 5 Consultas DQL (SELECT)
-- ==========================================================

USE clinica_medica;

-- Consulta 1 (Filtro simples com WHERE e ORDER BY):
-- Listar todos os pacientes com convênio 'Particular', ordenados por nome em ordem alfabética.
SELECT
    nome AS paciente,
    cpf,
    data_nascimento,
    telefone,
    convenio
FROM paciente
WHERE convenio = 'Particular'
ORDER BY nome ASC;

-- Consulta 2 (JOIN entre 2 tabelas):
-- Listar todos os médicos ativos e suas respectivas especialidades.
SELECT
    m.nome AS medico,
    m.crm,
    e.nome AS especialidade,
    m.email
FROM medico m
INNER JOIN especialidade e ON m.id_especialidade = e.id_especialidade
WHERE m.ativo = TRUE
ORDER BY e.nome ASC, m.nome ASC;

-- Consulta 3 (JOIN entre 4 tabelas):
-- Exibir o relatório completo de consultas realizadas, mostrando data/hora, paciente, convênio, médico, especialidade e valor.
SELECT
    c.data_hora,
    p.nome AS paciente,
    p.convenio,
    m.nome AS medico,
    e.nome AS especialidade,
    c.valor,
    c.status
FROM consulta c
INNER JOIN paciente p ON c.id_paciente = p.id_paciente
INNER JOIN medico m ON c.id_medico = m.id_medico
INNER JOIN especialidade e ON m.id_especialidade = e.id_especialidade
WHERE c.status = 'Realizada'
ORDER BY c.data_hora ASC;

-- Consulta 4 (Agregação com GROUP BY, COUNT e SUM):
-- Calcular o total de consultas realizadas e o faturamento total por médico.
SELECT
    m.nome AS medico,
    e.nome AS especialidade,
    COUNT(c.id_consulta) AS total_consultas_realizadas,
    SUM(c.valor) AS faturamento_total
FROM medico m
INNER JOIN especialidade e ON m.id_especialidade = e.id_especialidade
INNER JOIN consulta c ON m.id_medico = c.id_medico
WHERE c.status = 'Realizada'
GROUP BY m.id_medico, m.nome, e.nome
ORDER BY faturamento_total DESC;

-- Consulta 5 (Agregação com GROUP BY e HAVING):
-- Listar as especialidades que tiveram 2 ou mais consultas realizadas e faturamento total superior a R$ 500,00.
SELECT
    e.nome AS especialidade,
    COUNT(c.id_consulta) AS qtd_consultas,
    SUM(c.valor) AS faturamento_especialidade,
    ROUND(AVG(c.valor), 2) AS ticket_medio
FROM especialidade e
INNER JOIN medico m ON e.id_especialidade = m.id_especialidade
INNER JOIN consulta c ON m.id_medico = c.id_medico
WHERE c.status = 'Realizada'
GROUP BY e.id_especialidade, e.nome
HAVING COUNT(c.id_consulta) >= 2
   AND SUM(c.valor) > 500.00
ORDER BY faturamento_especialidade DESC;