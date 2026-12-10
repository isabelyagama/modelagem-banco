# Banco de Dados Relacional & SQL

**Atividade em Aula — Modelagem, Manipulação e Consulta de Dados**

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-DDL%20%7C%20DML%20%7C%20DQL-orange?style=for-the-badge)
![Mermaid](https://img.shields.io/badge/Diagramas-Mermaid-FF3670?style=for-the-badge&logo=mermaid&logoColor=white)
![Status](https://img.shields.io/badge/Status-Concluído-brightgreen?style=for-the-badge)

Repositório desenvolvido para reunir atividades práticas de banco de dados relacionais, envolvendo modelagem conceitual e lógica, definição de regras de negócio, integridade referencial e implementação de scripts SQL utilizando MySQL.

**Repositório:** [github.com/isabelyagama/modelagem-banco](https://github.com/isabelyagama/modelagem-banco)

---

## Sumário

- [Sobre o Projeto](#sobre-o-projeto)
- [Exercícios Desenvolvidos](#exercícios-desenvolvidos)
- [Etapas de Desenvolvimento](#etapas-de-desenvolvimento)
- [Estrutura do Repositório](#estrutura-do-repositório)
- [Como Executar](#como-executar)
- [Uso de Inteligência Artificial](#uso-de-inteligência-artificial)
- [Tecnologias e Ferramentas](#tecnologias-e-ferramentas)

---

## Sobre o Projeto

O objetivo desta atividade é aplicar os principais conceitos de banco de dados relacionais, transformando necessidades e regras de negócio em estruturas organizadas e funcionais.

Cada exercício contempla desde o levantamento de requisitos até a implementação e execução de consultas SQL.

O desenvolvimento foi dividido nas seguintes etapas:

- **Levantamento de requisitos:** identificação das necessidades de cada sistema.
- **Regras de negócio:** definição das condições e restrições do sistema.
- **Modelagem conceitual (MER):** identificação de entidades, atributos e relacionamentos.
- **Modelagem lógica (DER):** definição de tabelas, chaves primárias (PK), chaves estrangeiras (FK) e restrições.
- **Implementação (DDL):** criação dos bancos de dados e tabelas.
- **Manipulação (DML):** inserção, atualização e exclusão de registros.
- **Consultas (DQL):** extração e análise de informações utilizando comandos SQL.

---

## Exercícios Desenvolvidos

O repositório reúne três projetos, cada um representando um cenário diferente de aplicação de banco de dados.

### 1. Catálogo Musical

Sistema de organização de informações musicais, envolvendo artistas, gêneros, álbuns e faixas.

- **Schema:** `catalogo_musical`
- **Entidades:** `artista`, `genero`, `album` e `faixa`.

**[Acessar projeto](./catalogo-musical)**

### 2. Clínica Médica

Modelagem de um sistema de gerenciamento de informações de uma clínica médica, contemplando especialidades, médicos, pacientes e consultas.

- **Schema:** `clinica_medica`
- **Entidades:** `especialidade`, `medico`, `paciente` e `consulta`.

**[Acessar projeto](./clinica)**

### 3. Processo Eleitoral

Modelagem de um sistema eleitoral fictício, com organização de candidatos, partidos, eleitores, cargos e registros de votos.

- **Schema:** `eleicao_ficticia`
- **Entidades:** `cargo`, `partido`, `candidato`, `eleitor` e `voto`.

**[Acessar projeto](./eleição)**

> **Observação:** Todos os dados utilizados nos exercícios são fictícios e foram desenvolvidos exclusivamente para fins educacionais.

---

## Etapas de Desenvolvimento

Cada projeto segue uma estrutura padronizada de desenvolvimento:

| Arquivo | Categoria | Descrição |
|---|---|---|
| `requisitos.md` | Requisitos | Descrição das necessidades do sistema. |
| `regras-de-negocio.md` | Regras de negócio | Definição das condições e restrições. |
| `mer.md` | MER | Representação conceitual do banco de dados. |
| `der.md` | DER | Representação lógica das entidades e relacionamentos. |
| `01_ddl.sql` | DDL | Criação do banco, tabelas e restrições. |
| `02_dml.sql` | DML | Inserção, atualização e exclusão de registros. |
| `03_dql.sql` | DQL | Consultas e análise dos dados. |

---

## Estrutura do Repositório

A organização dos arquivos foi definida para facilitar a navegação, manutenção e compreensão de cada exercício.

```text
modelagem-banco/
│
├── README.md
│
├── catalogo-musical/
│   ├── docs/
│   │   ├── diagramas/
│   │   ├── evidencias/
│   │   ├── prompts/
│   │   ├── der.md
│   │   ├── mer.md
│   │   ├── regras-de-negocio.md
│   │   └── requisitos.md
│   │
│   └── sql/
│       ├── 01_ddl.sql
│       ├── 02_dml.sql
│       └── 03_dql.sql
│
├── clinica/
│   ├── README.md
│   ├── docs/
│   └── sql/
│
└── eleição/
    ├── README.md
    ├── docs/
    └── sql/
```

---

## Como Executar

### Pré-requisitos

Para executar os exercícios, é necessário possuir:

- **MySQL Server 8.0.16 ou superior:** gerenciamento e execução do banco de dados.
- **MySQL Workbench:** interface gráfica para executar comandos SQL.
- **Alternativa:** phpMyAdmin (XAMPP) ou MySQL CLI.

### 1. Clonar o repositório

Abra o terminal e execute:

```bash
git clone https://github.com/isabelyagama/modelagem-banco.git
```

Entre na pasta do projeto:

```bash
cd modelagem-banco
```

### 2. Escolher um exercício

Acesse a pasta do projeto desejado e, em seguida, sua pasta `sql/`.

Exemplo:

```bash
cd catalogo-musical/sql
```

### 3. Executar os scripts SQL

Os arquivos devem ser executados na seguinte ordem:

| Ordem | Arquivo | Função |
|---|---|---|
| 1º | `01_ddl.sql` | Cria o banco de dados, tabelas, chaves e restrições. |
| 2º | `02_dml.sql` | Insere os dados e realiza operações de atualização e exclusão. |
| 3º | `03_dql.sql` | Executa consultas para extração e análise dos dados. |

**Importante:** respeite a ordem de execução para evitar erros relacionados à criação das tabelas e dependências entre registros.

---

## Uso de Inteligência Artificial

Durante o desenvolvimento, ferramentas de Inteligência Artificial foram utilizadas como apoio na elaboração de massas de dados fictícias e na construção de comandos `INSERT INTO`.

Para garantir transparência e confiabilidade:

- **Documentação:** os prompts utilizados estão disponíveis na pasta `docs/prompts/` de cada exercício.
- **Revisão técnica:** os scripts passaram por análise e validação manual.
- **Integridade referencial:** verificação das relações entre `PRIMARY KEY` e `FOREIGN KEY`.
- **Restrições:** validação de `UNIQUE`, `CHECK` e `DEFAULT`.
- **Tipagem:** utilização adequada de tipos como `INT`, `VARCHAR`, `DECIMAL`, `DATE`, `DATETIME` e `BOOLEAN`.
- **Execução:** verificação dos comandos SQL no MySQL.

A utilização da IA teve caráter complementar, sendo o conteúdo revisado para garantir sua coerência com os requisitos da atividade.

---

## Tecnologias e Ferramentas

| Tecnologia | Aplicação |
|---|---|
| MySQL 8.0+ | Sistema gerenciador de banco de dados. |
| SQL | Criação, manipulação e consulta de dados. |
| MySQL Workbench | Execução e gerenciamento dos scripts. |
| phpMyAdmin | Administração de bancos de dados. |
| Mermaid.js | Criação de diagramas. |
| Git | Controle de versão. |
| GitHub | Hospedagem e documentação do projeto. |

---

**Projeto desenvolvido para fins acadêmicos, com foco no aprendizado de modelagem e gerenciamento de bancos de dados relacionais.**
---
