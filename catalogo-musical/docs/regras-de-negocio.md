# Regras de Negócio — Catálogo Musical

1. **RN01 — Unicidade de Gênero:** Não podem existir dois gêneros musicais com o mesmo nome (`UNIQUE`).
2. **RN02 — Artista e Álbum (1:N):** Um artista pode lançar vários álbuns, mas cada álbum pertence obrigatoriamente a um único artista principal (`NOT NULL`).
3. **RN03 — Álbum e Faixa (1:N):** Um álbum possui uma ou mais faixas, e cada faixa pertence a exatamente um álbum (`NOT NULL`). Não pode haver duas faixas com o mesmo número dentro do mesmo álbum (`UNIQUE (id_album, numero_faixa)`).
4. **RN04 — Gênero e Faixa (1:N):** Cada faixa é classificada em um gênero musical obrigatório (`NOT NULL`).
5. **RN05 — Validações de Domínio (`CHECK` e `DEFAULT`):**
   - O ano de formação do artista e o ano de lançamento do álbum devem ser iguais ou superiores a `1900`.
   - O status `ativo` do artista assume `TRUE` (1) por padrão (`DEFAULT 1`).
   - A duração da faixa (`duracao_segundos`) deve ser maior que zero (`> 0`).
   - O contador de reproduções (`reproducoes`) inicia em `0` (`DEFAULT 0`) e não pode ser negativo (`>= 0`).