# Exercício — Processo Eleitoral Fictício

Modelagem conceitual, lógica e implementação física em MySQL de um banco de dados relacional para registo de um processo eleitoral fictício (cargos, partidos, candidatos, eleitores e votos).

> **Aviso Académico:** Todos os cargos, partidos, candidatos, títulos de eleitor e votos são inteiramente fictícios, destinados exclusivamente à prática de SQL.

## Ordem de Execução dos Scripts SQL

Execute os ficheiros da pasta `sql/` no MySQL Workbench, phpMyAdmin ou Terminal MySQL por esta ordem:

1. `sql/01_ddl.sql` — Cria a base de dados `eleicao_ficticia`, as tabelas, chaves primárias (PK), chaves estrangeiras (FK) e restrições (`UNIQUE`, `DEFAULT`, `CHECK`, `NOT NULL`).
2. `sql/02_dml.sql` — Popula as tabelas com dados fictícios e executa testes de `UPDATE` e `DELETE`.
3. `sql/03_dql.sql` — Executa as 5 consultas analíticas (DQL) propostas para o domínio.

## Documentação

- `docs/requisitos.md` — Escopo e entidades levantadas.
- `docs/regras-de-negocio.md` — Regras de integridade e cardinalidades.
- `docs/mer.md` — Modelo Entidade-Relacionamento (Conceitual).
- `docs/der.md` — Diagrama Entidade-Relacionamento (Lógico com PKs e FKs).
- `docs/prompts/geracao-dados.md` — Registo do prompt utilizado para geração da massa de dados.
- `docs/evidencias/` — Capturas de ecrã da execução no MySQL.