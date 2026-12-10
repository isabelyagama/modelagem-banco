# Exercício — Clínica Médica

Modelagem conceitual, lógica e implementação física em MySQL de um banco de dados relacional para gerenciamento de uma clínica médica (especialidades, médicos, pacientes e consultas).

## Ordem de Execução dos Scripts SQL

Execute os arquivos da pasta `sql/` no MySQL Workbench, phpMyAdmin ou Terminal MySQL nesta ordem:

1. `sql/01_ddl.sql` — Cria o banco de dados `clinica_medica`, as tabelas, chaves primárias (PK), chaves estrangeiras (FK) e restrições (`UNIQUE`, `DEFAULT`, `CHECK`, `NOT NULL`).
2. `sql/02_dml.sql` — Popula as tabelas com massa de dados fictícia e executa testes de `UPDATE` e `DELETE`.
3. `sql/03_dql.sql` — Executa as 5 consultas analíticas (DQL) propostas para o domínio.

## Documentação

- `docs/requisitos.md` — Escopo e entidades levantadas.
- `docs/regras-de-negocio.md` — Regras de integridade e cardinalidades.
- `docs/mer.md` — Modelo Entidade-Relacionamento (Conceitual).
- `docs/der.md` — Diagrama Entidade-Relacionamento (Lógico com PKs e FKs).
- `docs/prompts/geracao-dados.md` — Registro do prompt utilizado para geração da massa de dados.
- `docs/evidencias/` — Capturas de tela da execução no MySQL.