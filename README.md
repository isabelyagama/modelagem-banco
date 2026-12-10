

# 🗄️ Banco de Dados Relacional & SQL
### Atividade em Aula — Exercícios Introdutórios de Modelagem e Manipulação de Dados

![MySQL](https://img.shields.io/badge/MySQL-8.0%2B-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-DDL%20%7C%20DML%20%7C%20DQL-orange?style=for-the-badge)
![Mermaid](https://img.shields.io/badge/Diagramas-Mermaid-FF3670?style=for-the-badge&logo=mermaid&logoColor=white)
![Status](https://img.shields.io/badge/Status-Conclu%C3%ADdo-brightgreen?style=for-the-badge)

*Repositório dedicado à prática completa de modelagem conceitual (MER), modelagem lógica (DER), definição de integridade referencial e escrita de scripts SQL executáveis em MySQL.*

[Sobre](#-sobre-a-atividade) •
[Projetos](#-exercícios-desenvolvidos) •
[Estrutura](#-estrutura-do-repositório) •
[Como Executar](#-como-executar-os-scripts) •
[Uso de IA](#-uso-de-ia-e-revisão-técnica)

</div>

---

## 📌 Sobre a Atividade

Esta atividade consolida a jornada de transformação de regras de negócio do mundo real em um **modelo de dados relacional consistente e funcional**. Cada módulo foi desenvolvido passando por todas as etapas de engenharia de dados:

- [x] **Levantamento de Requisitos & Regras de Negócio** (`requisitos.md` e `regras-de-negocio.md`)
- [x] **Modelagem Conceitual (MER)** — Entidades, atributos e cardinalidades (`mer.md`)
- [x] **Modelagem Lógica (DER)** — Mapeamento de chaves `PK`, `FK`, `UNIQUE`, `CHECK` e `DEFAULT` (`der.md`)
- [x] **Implementação Física (`01_ddl.sql`)** — Criação dos schemas, tabelas e constraints
- [x] **Carga e Manipulação (`02_dml.sql`)** — Massa de dados fictícia (`INSERT`) e testes de `UPDATE` e `DELETE`
- [x] **Consultas Analíticas (`03_dql.sql`)** — Resolução de 5 cenários de negócio com `JOIN`, `GROUP BY` e `HAVING`
- [x] **Evidências & Diagramas** — Prints da execução no MySQL e engenharia reversa (`docs/evidencias/`)

---

## 📂 Exercícios Desenvolvidos

| Módulo | Domínio / Tema | Schema MySQL | Entidades Modeladas |
| :--- | :--- | :--- | :--- |
| 🎵 **[`catalogo-musical/`](./catalogo-musical)** | **Catálogo Musical** | `catalogo_musical` | `artista`, `genero`, `album`, `faixa` |
| 🏥 **[`clinica/`](./clinica)** | **Clínica Médica** | `clinica_medica` | `especialidade`, `medico`, `paciente`, `consulta` |
| 🗳️ **[`eleição/`](./eleição)** | **Processo Eleitoral Fictício** | `eleicao_ficticia` | `cargo`, `partido`, `candidato`, `eleitor`, `voto` |

> **Nota Académica:** Todos os dados inseridos nos scripts DML (nomes, documentos, títulos eleitorais, CRMs, telefones e votos) são **100% fictícios**, elaborados exclusivamente para fins educacionais.

---

## 🗂️ Estrutura do Repositório

Todos os exercícios seguem uma arquitetura padronizada para facilitar a leitura, manutenção e avaliação:

```text
📦 repositorio-banco-de-dados
 ┣ 📜 README.md
 ┣ 📂 catalogo-musical
 ┃ ┣ 📂 docs
 ┃ ┃ ┣ 📂 diagramas         # Exportações visuais do DER (Workbench / Mermaid)
 ┃ ┃ ┣ 📂 evidencias        # Prints de execução dos scripts e consultas
 ┃ ┃ ┣ 📂 prompts           # Prompts documentados usados na geração de dados
 ┃ ┃ ┣ 📜 der.md            # Diagrama Entidade-Relacionamento (Lógico)
 ┃ ┃ ┣ 📜 mer.md            # Modelo Entidade-Relacionamento (Conceitual)
 ┃ ┃ ┣ 📜 regras-de-negocio.md
 ┃ ┃ ┗ 📜 requisitos.md
 ┃ ┗ 📂 sql
 ┃   ┣ 📜 01_ddl.sql        # Criação do banco, tabelas, PKs, FKs e constraints
 ┃   ┣ 📜 02_dml.sql        # Carga de dados fictícios + testes de UPDATE/DELETE
 ┃   ┗ 📜 03_dql.sql        # 5 consultas DQL (SELECT, JOIN, GROUP BY, HAVING)
 ┣ 📂 clinica
 ┃ ┣ 📜 README.md
 ┃ ┣ 📂 docs/ ...
 ┃ ┗ 📂 sql/ ...
 ┗ 📂 eleição
   ┣ 📜 README.md
   ┣ 📂 docs/ ...
   ┗ 📂 sql/ ...

```

---

## 🚀 Como Executar os Scripts

### Pré-requisitos

* **MySQL Server 8.0.16+** *(necessário para aplicação efetiva das restrições `CHECK`)*
* **MySQL Workbench**, **phpMyAdmin (XAMPP)** ou **MySQL CLI**

### Passo a passo

1. **Clone este repositório:**
```bash
git clone [https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git](https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git)
cd SEU-REPOSITORIO

```


2. **Execute os scripts SQL na ordem exata** dentro da pasta `sql/` do exercício escolhido:
| Ordem | Arquivo | Categoria | O que faz |
| --- | --- | --- | --- |
| **1º** | `01_ddl.sql` | **DDL** | Cria o banco de dados, tabelas, chaves (`PK`/`FK`) e restrições. |
| **2º** | `02_dml.sql` | **DML** | Insere os registros fictícios e valida operações de `UPDATE` e `DELETE`. |
| **3º** | `03_dql.sql` | **DQL** | Executa as 5 consultas de extração e análise de dados. |



---

## 🤖 Uso de IA e Revisão Técnica

Em conformidade com as diretrizes da atividade, ferramentas de Inteligência Artificial foram utilizadas como apoio para gerar massas de dados fictícias coerentes e acelerar a escrita dos comandos `INSERT INTO`.

* **Transparência:** Todos os prompts utilizados estão documentados na pasta `docs/prompts/` de cada projeto.
* **Auditoria Manual:** Cada script gerado passou por validação técnica rigorosa cobrindo:
* ✔️ Integridade referencial entre `PRIMARY KEY` e `FOREIGN KEY`;
* ✔️ Prevenção de duplicidades com `UNIQUE` simples e compostas;
* ✔️ Regras de domínio aplicadas via `CHECK` e valores padrão com `DEFAULT`;
* ✔️ Tipagem adequada (`INT`, `VARCHAR`, `DECIMAL`, `DATE`, `DATETIME`, `BOOLEAN`);
* ✔️ Execução limpa e sem erros de sintaxe ou restrição no MySQL 8.0+.



---

## 🛠️ Ferramentas Utilizadas

* **SGBD:** MySQL 8.0+
* **Clientes SQL:** MySQL Workbench & phpMyAdmin
* **Diagramação:** Mermaid.js & Engenharia Reversa EER
* **Versionamento:** Git & GitHub

---
