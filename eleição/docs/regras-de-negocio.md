# Regras de Negócio — Processo Eleitoral Fictício

1. **RN01 — Unicidade de Cargo:** O nome do cargo (`nome_cargo`) e o número de vagas (`numero_vagas`) não podem repetir-se entre cargos distintos (`UNIQUE`).
2. **RN02 — Unicidade de Partido:** A sigla (`sigla`), o nome (`nome`) e o número do partido (`numero`) devem ser únicos (`UNIQUE`).
3. **RN03 — Candidato, Cargo e Partido (1:N):**
   - Um cargo pode ser disputado por vários candidatos, mas cada candidato concorre a exatamente um cargo (`NOT NULL`).
   - Um partido pode filiar vários candidatos, mas cada candidato está filiado a um único partido (`NOT NULL`).
   - O nome do candidato (`nome`) e o seu número (`numero_candidato`) são únicos.
4. **RN04 — Eleitor e Voto (1:0..1):** Cada eleitor cadastrado pode registar no máximo **um** voto neste pleito simplificado. Para garantir essa regra estruturalmente, a chave primária de `voto` é o próprio `titulo_eleitor` (que também é chave estrangeira para `eleitor`).
5. **RN05 — Candidato e Voto (1:N):** Um candidato pode receber zero ou vários votos, e cada voto está associado obrigatoriamente a um único candidato cadastrado (`NOT NULL`).
6. **RN06 — Validações de Domínio (`CHECK` e `DEFAULT`):**
   - O salário do cargo (`salario`) deve ser maior que zero (`> 0`).
   - O número de vagas (`numero_vagas`) deve ser pelo menos 1 (`>= 1`).
   - O número do partido (`numero`) deve estar entre `100` e `999`.
   - A data e hora do voto (`data_hora_voto`) assume o timestamp atual por padrão (`DEFAULT CURRENT_TIMESTAMP`).