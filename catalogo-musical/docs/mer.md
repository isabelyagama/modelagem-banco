# MER — Modelo Entidade-Relacionamento (Catálogo Musical)

## Entidades e Relacionamentos

- **ARTISTA (1) —— lança —— (N) ALBUM:** Um artista pode lançar zero ou vários álbuns; cada álbum é lançado por exatamente um artista.
- **ALBUM (1) —— contém —— (N) FAIXA:** Um álbum contém várias faixas; cada faixa pertence a exatamente um álbum.
- **GENERO (1) —— classifica —— (N) FAIXA:** Um gênero classifica várias faixas; cada faixa possui um gênero principal.

## Diagrama Conceitual (Mermaid)

```mermaid
erDiagram
    ARTISTA ||--o{ ALBUM : lanca
    ALBUM ||--|{ FAIXA : contem
    GENERO ||--o{ FAIXA : classifica