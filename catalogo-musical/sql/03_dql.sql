-- ==========================================================
-- 03_dql.sql — 5 Consultas DQL (SELECT)
-- ==========================================================

USE catalogo_musical;

-- Consulta 1 (Filtro simples e ordenação):
-- Listar todas as faixas com mais de 30.000 reproduções, ordenadas da mais tocada para a menos tocada.
SELECT
    titulo AS faixa,
    duracao_segundos,
    reproducoes
FROM faixa
WHERE reproducoes > 30000
ORDER BY reproducoes DESC;

-- Consulta 2 (JOIN entre 2 tabelas):
-- Listar todos os álbuns lançados a partir de 2018 com o nome do respectivo artista e país de origem.
SELECT
    al.titulo AS album,
    al.ano_lancamento,
    al.tipo,
    ar.nome AS artista,
    ar.pais_origem
FROM album al
INNER JOIN artista ar ON al.id_artista = ar.id_artista
WHERE al.ano_lancamento >= 2018
ORDER BY al.ano_lancamento DESC, al.titulo ASC;

-- Consulta 3 (JOIN entre 4 tabelas):
-- Exibir o catálogo completo de faixas mostrando: nome da faixa, álbum, artista e gênero musical.
SELECT
    f.titulo AS faixa,
    f.numero_faixa,
    al.titulo AS album,
    ar.nome AS artista,
    g.nome AS genero
FROM faixa f
INNER JOIN album al ON f.id_album = al.id_album
INNER JOIN artista ar ON al.id_artista = ar.id_artista
INNER JOIN genero g ON f.id_genero = g.id_genero
ORDER BY ar.nome ASC, al.ano_lancamento ASC, f.numero_faixa ASC;

-- Consulta 4 (Agregação com GROUP BY e funções SUM/COUNT/AVG):
-- Calcular a quantidade de faixas, a duração total (em segundos) e o total de reproduções por álbum.
SELECT
    al.titulo AS album,
    ar.nome AS artista,
    COUNT(f.id_faixa) AS total_faixas,
    SUM(f.duracao_segundos) AS duracao_total_segundos,
    SUM(f.reproducoes) AS total_reproducoes
FROM album al
INNER JOIN artista ar ON al.id_artista = ar.id_artista
LEFT JOIN faixa f ON al.id_album = f.id_album
GROUP BY al.id_album, al.titulo, ar.nome
ORDER BY total_reproducoes DESC;

-- Consulta 5 (Agregação com GROUP BY e HAVING):
-- Listar os gêneros musicais que possuem mais de 3 faixas cadastradas e média de reproduções superior a 25.000.
SELECT
    g.nome AS genero,
    COUNT(f.id_faixa) AS qtd_faixas,
    ROUND(AVG(f.reproducoes), 2) AS media_reproducoes
FROM genero g
INNER JOIN faixa f ON g.id_genero = f.id_genero
GROUP BY g.id_genero, g.nome
HAVING COUNT(f.id_faixa) > 3
   AND AVG(f.reproducoes) > 25000
ORDER BY media_reproducoes DESC;