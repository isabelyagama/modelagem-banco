### `docs/der.md`
```markdown
# DER — Diagrama Entidade-Relacionamento (Clínica Médica)

## Mapeamento Lógico (PK e FK)

- **`especialidade`**: `id_especialidade` (PK)
- **`medico`**: `id_medico` (PK), `id_especialidade` (FK → `especialidade.id_especialidade`)
- **`paciente`**: `id_paciente` (PK)
- **`consulta`**: `id_consulta` (PK), `id_medico` (FK → `medico.id_medico`), `id_paciente` (FK → `paciente.id_paciente`)

## Diagrama Lógico (Mermaid)

```mermaid
erDiagram
    ESPECIALIDADE ||--o{ MEDICO : possui
    MEDICO ||--o{ CONSULTA : realiza
    PACIENTE ||--o{ CONSULTA : agenda

    ESPECIALIDADE {
        INT id_especialidade PK
        VARCHAR nome UK
    }

    MEDICO {
        INT id_medico PK
        VARCHAR nome
        VARCHAR crm UK
        VARCHAR telefone
        VARCHAR email UK
        BOOLEAN ativo
        INT id_especialidade FK
    }

    PACIENTE {
        INT id_paciente PK
        VARCHAR nome
        VARCHAR cpf UK
        DATE data_nascimento
        VARCHAR telefone
        VARCHAR convenio
    }

    CONSULTA {
        INT id_consulta PK
        DATETIME data_hora
        DECIMAL valor
        VARCHAR status
        VARCHAR observacoes
        INT id_medico FK
        INT id_paciente FK
    }