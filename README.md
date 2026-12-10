Markdown# Atividade em Aula — Exercícios Introdutórios de Banco de Dados

Repositório desenvolvido para praticar os fundamentos de **Banco de Dados Relacional** e **SQL** (DDL, DML e DQL), percorrendo todo o ciclo de desenvolvimento: levantamento de requisitos, regras de negócio, modelagem conceitual (MER), modelagem lógica (DER), definição de chaves (PK/FK), criação das estruturas, carga de dados fictícios, consultas analíticas e registro de evidências.

---

## Escopo e Entregáveis por Exercício

Para cada cenário proposto, foram produzidos os seguintes artefatos:

1. **MER (Modelo Entidade-Relacionamento):** identificação das entidades, atributos e cardinalidades (`docs/mer.md`).
2. **DER (Diagrama Entidade-Relacionamento):** mapeamento lógico com chaves primárias, estrangeiras e tipos de dados (`docs/der.md`).
3. **Definição de Chaves e Restrições:** configuração de `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `DEFAULT`, `CHECK` e `NOT NULL`.
4. **Script DDL (`sql/01_ddl.sql`):** criação do banco de dados e das tabelas.
5. **Script DML (`sql/02_dml.sql`):** população das tabelas com dados fictícios (`INSERT INTO`) e testes de atualização (`UPDATE`) e exclusão (`DELETE`).
6. **Consultas DQL (`sql/03_dql.sql`):** resolução de 5 consultas envolvendo filtros (`WHERE`), ordenação (`ORDER BY`), junções (`INNER JOIN` / `LEFT JOIN`) e agregações (`GROUP BY`, `HAVING`, `COUNT`, `SUM`, `AVG`).
7. **Evidências de Execução (`docs/evidencias/`):** capturas de tela da execução dos scripts e dos diagramas gerados no MySQL.

---

## Estrutura do Repositório

```text
.
├── README.md
├── catalogo-musical/
│   ├── docs/
│   │   ├── diagramas/
│   │   ├── evidencias/
│   │   ├── prompts/
│   │   ├── der.md
│   │   ├── mer.md
│   │   ├── regras-de-negocio.md
│   │   └── requisitos.md
│   └── sql/
│       ├── 01_ddl.sql
│       ├── 02_dml.sql
│       └── 03_dql.sql
├── clinica/
│   ├── README.md
│   ├── docs/
│   └── sql/
├── eleição/
│   ├── README.md
│   ├── docs/
│   └── sql/
└── revendedora/          # (caso incluído no repositório)
    ├── README.md
    ├── docs/
    └── sql/

---
Pasta,Tema,Banco de Dados,Tabelas Principais
catalogo-musical/,Catálogo Musical,catalogo_musical,"artista, genero, album, faixa"
clinica/,Clínica Médica,clinica_medica,"especialidade, medico, paciente, consulta"
eleição/,Processo Eleitoral Fictício,eleicao_ficticia,"cargo, partido, candidato, eleitor, voto"

Como Executar os Scripts
Abra o MySQL Workbench, phpMyAdmin (XAMPP) ou Terminal MySQL (versão 8.0.16 ou superior para validação efetiva das restrições CHECK).

Acesse a pasta sql/ do exercício desejado e execute os scripts rigorosamente nesta ordem:

* 01_ddl.sql — Cria o banco de dados e toda a estrutura relacional.

* 02_dml.sql — Insere a massa de dados fictícia e executa os testes de UPDATE e DELETE.

* 03_dql.sql — Executa as 5 consultas de análise de dados.

Uso de Inteligência Artificial e Revisão Técnica
Finalidade: A IA foi utilizada como apoio na geração de massa de dados fictícia (INSERT INTO) e na estruturação inicial dos scripts.

Documentação: Os prompts empregados em cada exercício estão registrados em docs/prompts/.

Revisão e Validação: Todos os modelos e scripts passaram por revisão manual de:

Integridade referencial entre chaves primárias (PK) e estrangeiras (FK);

Restrições de unicidade (UNIQUE), valores padrão (DEFAULT) e regras de domínio (CHECK);

Tipos de dados adequados a cada atributo (INT, VARCHAR, DECIMAL, DATE, DATETIME, BOOLEAN);

Execução limpa e sem erros diretamente no MySQL.

Ferramentas Utilizadas
SGBD / Cliente SQL: MySQL 8.0+ / MySQL Workbench / phpMyAdmin

Modelagem e Diagramação: Mermaid / draw.io / Engenharia Reversa do MySQL Workbench

Versionamento: Git e GitHub


Se você também quiser o exercício da **Revendedora de Carros** no mesmo padrão para completar os 4 tópicos citados no enunciado original, é só avisar!
