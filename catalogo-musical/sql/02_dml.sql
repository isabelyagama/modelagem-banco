-- ==========================================================
-- 02_dml.sql — Massa de dados fictícia e testes de DML
-- ==========================================================

USE catalogo_musical;

-- 1. Inserção de Gêneros Musicais
INSERT INTO genero (nome) VALUES
    ('Rock Alternativo'),
    ('MPB Contemporanea'),
    ('Jazz Fusion'),
    ('Eletronica'),
    ('Indie Pop');

-- 2. Inserção de Artistas (fictícios)
INSERT INTO artista (nome, pais_origem, ano_formacao, ativo) VALUES
    ('Banda Horizonte Azul', 'Brasil', 2012, TRUE),
    ('Clara Montanha', 'Brasil', 2016, TRUE),
    ('Quarteto Solar', 'Portugal', 2008, TRUE),
    ('Sintese Urbana', 'Brasil', 2019, TRUE),
    ('Os Viajantes do Tempo', 'Argentina', 1998, FALSE),
    ('Luna & Os Ecos', 'Chile', 2021, TRUE);

-- 3. Inserção de Álbuns (fictícios)
INSERT INTO album (titulo, ano_lancamento, tipo, id_artista) VALUES
    ('Caminhos de Vidro', 2015, 'Estudio', 1),
    ('Acustico no Teatro', 2020, 'Ao Vivo', 1),
    ('Maré Mansa', 2018, 'Estudio', 2),
    ('Cartas de Outono', 2022, 'EP', 2),
    ('Improviso Atlântico', 2014, 'Estudio', 3),
    ('Frequencia Noturna', 2023, 'Estudio', 4),
    ('Relogios Quebrados', 2005, 'Coletanea', 5),
    ('Sinais de Neon', 2024, 'EP', 6);

-- 4. Inserção de Faixas (fictícias)
INSERT INTO faixa (numero_faixa, titulo, duracao_segundos, reproducoes, id_album, id_genero) VALUES
    -- Álbum 1: Caminhos de Vidro
    (1, 'Abertura em Cinza', 215, 15400, 1, 1),
    (2, 'Janela Aberta', 248, 42300, 1, 1),
    (3, 'Chuva na Estrada', 198, 19800, 1, 5),
    -- Álbum 2: Acustico no Teatro
    (1, 'Janela Aberta (Ao Vivo)', 275, 31200, 2, 1),
    (2, 'Ultimo Trem', 310, 28900, 2, 2),
    -- Álbum 3: Maré Mansa
    (1, 'Brisa do Sul', 204, 55000, 3, 2),
    (2, 'Barco de Papel', 232, 61400, 3, 2),
    (3, 'Canto da Serra', 189, 14200, 3, 2),
    -- Álbum 4: Cartas de Outono
    (1, 'Folhas Secas', 176, 22100, 4, 5),
    (2, 'Cafe Frio', 210, 18750, 4, 2),
    -- Álbum 5: Improviso Atlântico
    (1, 'Travessia', 420, 12900, 5, 3),
    (2, 'Horizonte Leste', 385, 9800, 5, 3),
    (3, 'Noite em Lisboa', 340, 17600, 5, 3),
    -- Álbum 6: Frequencia Noturna
    (1, 'Pulso Digital', 260, 48900, 6, 4),
    (2, 'Luzes da Cidade', 295, 53100, 6, 4),
    (3, 'Eco Infinito', 240, 27400, 6, 4),
    -- Álbum 7: Relogios Quebrados
    (1, 'Ponteiro Parado', 225, 39500, 7, 1),
    (2, 'Memoria Antiga', 254, 21000, 7, 1),
    -- Álbum 8: Sinais de Neon
    (1, 'Estrela Guia', 195, 33800, 8, 5),
    (2, 'Madrugada Clara', 218, 29400, 8, 5);

-- 5. Teste de UPDATE (atualizando reproduções de uma faixa)
UPDATE faixa
SET reproducoes = reproducoes + 1000
WHERE id_faixa = 1;

-- 6. Teste de INSERT seguido de DELETE (registro exclusivamente de teste)
INSERT INTO genero (nome) VALUES ('Genero Temporario Teste');
DELETE FROM genero WHERE nome = 'Genero Temporario Teste';