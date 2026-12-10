# Regras de Negócio — Clínica Médica

1. **RN01 — Unicidade de Especialidade:** Não podem existir duas especialidades com o mesmo nome (`UNIQUE`).
2. **RN02 — Identificação Única de Médicos e Pacientes:**
   - Cada médico possui um registro profissional `crm` único e um `email` único (`UNIQUE`).
   - Cada paciente possui um `cpf` único (`UNIQUE`).
3. **RN03 — Especialidade e Médico (1:N):** Uma especialidade possui vários médicos, e cada médico atua em uma especialidade principal obrigatória (`NOT NULL`).
4. **RN04 — Médico, Paciente e Consulta (1:N):** Um médico realiza várias consultas e um paciente pode agendar várias consultas; cada consulta pertence obrigatoriamente a um único médico e a um único paciente (`NOT NULL`).
5. **RN05 — Conflito de Horário do Médico:** Um mesmo médico não pode ter duas consultas marcadas exatamente na mesma data e hora (`UNIQUE (id_medico, data_hora)`).
6. **RN06 — Valores Padrão e Validações (`DEFAULT` e `CHECK`):**
   - O status `ativo` do médico inicia como `TRUE` (`DEFAULT TRUE`).
   - O campo `convenio` do paciente assume `'Particular'` quando não informado (`DEFAULT 'Particular'`).
   - O `status` da consulta assume `'Agendada'` por padrão (`DEFAULT 'Agendada'`) e aceita apenas `'Agendada'`, `'Realizada'` ou `'Cancelada'`.
   - O `valor` da consulta deve ser maior ou igual a zero (`CHECK (valor >= 0)`).