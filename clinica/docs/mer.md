# MER — Modelo Entidade-Relacionamento (Clínica Médica)

## Entidades e Relacionamentos

- **ESPECIALIDADE (1) —— possui —— (N) MEDICO:** Uma especialidade agrupa zero ou vários médicos; cada médico está vinculado a uma especialidade.
- **MEDICO (1) —— realiza —— (N) CONSULTA:** Um médico realiza várias consultas; cada consulta é atendida por um único médico.
- **PACIENTE (1) —— agenda —— (N) CONSULTA:** Um paciente agenda várias consultas; cada consulta pertence a um único paciente.

## Diagrama Conceitual (Mermaid)

```mermaid
erDiagram
    ESPECIALIDADE ||--o{ MEDICO : possui
    MEDICO ||--o{ CONSULTA : realiza
    PACIENTE ||--o{ CONSULTA : agenda