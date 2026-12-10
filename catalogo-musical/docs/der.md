### `docs/der.md`
```markdown
# DER — Diagrama Entidade-Relacionamento (Catálogo Musical)

## Mapeamento Lógico (PK e FK)

- **`artista`**: `id_artista` (PK)
- **`genero`**: `id_genero` (PK)
- **`album`**: `id_album` (PK), `id_artista` (FK → `artista.id_artista`)
- **`faixa`**: `id_faixa` (PK), `id_album` (FK → `album.id_album`), `id_genero` (FK → `genero.id_genero`)

## Diagrama Lógico (Mermaid)

```mermaid
erDiagram
    ARTISTA ||--o{ ALBUM : lanca
    ALBUM ||--|{ FAIXA : contem
    GENERO ||--o{ FAIXA : classifica

    ARTISTA {
        INT id_artista PK
        VARCHAR nome
        VARCHAR pais_origem
        INT ano_formacao
        BOOLEAN ativo
    }

    GENERO {
        INT id_genero PK
        VARCHAR nome UK
    }

    ALBUM {
        INT id_album PK
        VARCHAR titulo
        INT ano_lancamento
        VARCHAR tipo
        INT id_artista FK
    }

    FAIXA {
        INT id_faixa PK
        INT numero_faixa
        VARCHAR titulo
        INT duracao_segundos
        INT reproducoes
        INT id_album FK
        INT id_genero FK
    }