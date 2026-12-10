### `docs/der.md`
```markdown
# DER — Diagrama Entidade-Relacionamento (Processo Eleitoral Fictício)

## Mapeamento Lógico (PK e FK)

- **`cargo`**: `codigo_cargo` (PK)
- **`partido`**: `codigo_partido` (PK)
- **`candidato`**: `numero_candidato` (PK), `codigo_cargo` (FK → `cargo.codigo_cargo`), `codigo_partido` (FK → `partido.codigo_partido`)
- **`eleitor`**: `titulo_eleitor` (PK)
- **`voto`**: `titulo_eleitor` (PK, FK → `eleitor.titulo_eleitor`), `numero_candidato` (FK → `candidato.numero_candidato`)

## Diagrama Lógico (Mermaid)

```mermaid
erDiagram
    CARGO ||--o{ CANDIDATO : possui
    PARTIDO ||--o{ CANDIDATO : filia
    ELEITOR ||--o| VOTO : deposita
    CANDIDATO ||--o{ VOTO : recebe

    CARGO {
        INT codigo_cargo PK
        VARCHAR nome_cargo UK
        DECIMAL salario
        INT numero_vagas UK
    }

    PARTIDO {
        INT codigo_partido PK
        CHAR sigla UK
        VARCHAR nome UK
        INT numero UK
    }

    CANDIDATO {
        INT numero_candidato PK
        VARCHAR nome UK
        INT codigo_cargo FK
        INT codigo_partido FK
    }

    ELEITOR {
        VARCHAR titulo_eleitor PK
        VARCHAR nome
        CHAR zona_eleitoral
        CHAR sessao_eleitoral
    }

    VOTO {
        VARCHAR titulo_eleitor PK,FK
        INT numero_candidato FK
        DATETIME data_hora_voto
    }