-- ==========================================================
-- 03_dql.sql — 5 Consultas DQL (SELECT)
-- ==========================================================

USE eleicao_ficticia;

-- Consulta 1 (Filtro simples e ordenação):
-- Listar todos os cargos com salário superior a R$ 14.000,00, ordenados do maior salário para o menor.
SELECT
    codigo_cargo,
    nome_cargo,
    salario,
    numero_vagas
FROM cargo
WHERE salario > 14000.00
ORDER BY salario DESC;

-- Consulta 2 (JOIN entre 3 tabelas):
-- Listar todos os candidatos inscritos mostrando número, nome do candidato, cargo disputado e sigla/nome do partido.
SELECT
    c.numero_candidato,
    c.nome AS candidato,
    cg.nome_cargo AS cargo,
    p.sigla AS sigla_partido,
    p.nome AS partido
FROM candidato c
INNER JOIN cargo cg ON c.codigo_cargo = cg.codigo_cargo
INNER JOIN partido p ON c.codigo_partido = p.codigo_partido
ORDER BY cg.codigo_cargo ASC, c.numero_candidato ASC;

-- Consulta 3 (LEFT JOIN para identificar abstenções):
-- Listar os eleitores cadastrados que NÃO registaram voto (abstenção), mostrando título, nome, zona e secção.
SELECT
    e.titulo_eleitor,
    e.nome AS eleitor,
    e.zona_eleitoral,
    e.sessao_eleitoral
FROM eleitor e
LEFT JOIN voto v ON e.titulo_eleitor = v.titulo_eleitor
WHERE v.titulo_eleitor IS NULL
ORDER BY e.titulo_eleitor ASC;

-- Consulta 4 (Agregação com LEFT JOIN, GROUP BY e COUNT):
-- Apurar o total de votos recebidos por cada candidato (incluindo candidatos com 0 votos), ordenados dos mais votados para os menos votados.
SELECT
    c.numero_candidato,
    c.nome AS candidato,
    cg.nome_cargo AS cargo,
    p.sigla AS partido,
    COUNT(v.titulo_eleitor) AS total_votos
FROM candidato c
INNER JOIN cargo cg ON c.codigo_cargo = cg.codigo_cargo
INNER JOIN partido p ON c.codigo_partido = p.codigo_partido
LEFT JOIN voto v ON c.numero_candidato = v.numero_candidato
GROUP BY c.numero_candidato, c.nome, cg.nome_cargo, p.sigla
ORDER BY total_votos DESC, c.nome ASC;

-- Consulta 5 (Agregação com GROUP BY e HAVING):
-- Listar os partidos que obtiveram 3 ou mais votos no total geral da eleição.
SELECT
    p.sigla,
    p.nome AS partido,
    COUNT(v.titulo_eleitor) AS total_votos_partido
FROM partido p
INNER JOIN candidato c ON p.codigo_partido = c.codigo_partido
INNER JOIN voto v ON c.numero_candidato = v.numero_candidato
GROUP BY p.codigo_partido, p.sigla, p.nome
HAVING COUNT(v.titulo_eleitor) >= 3
ORDER BY total_votos_partido DESC;