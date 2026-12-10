# Documentação de Uso de IA — Geração de Massa de Dados

## Prompt Utilizado

```text
Crie um script DML em SQL para MySQL 8.0+ para o banco de dados "clinica_medica" contendo exclusivamente dados fictícios.
Respeite todas as tabelas e restrições do DDL:
- especialidade (id_especialidade, nome UNIQUE) -> inserir 5 especialidades médicas.
- medico (id_medico, nome, crm UNIQUE, telefone, email UNIQUE, ativo, id_especialidade FK) -> inserir 6 médicos com prefixos fictícios (CRM-FICT-000X, TEL-FICT-XXXX).
- paciente (id_paciente, nome, cpf UNIQUE, data_nascimento, telefone, convenio) -> inserir 8 pacientes com documentos fictícios (FICT-CPF-XXX).
- consulta (id_consulta, data_hora, valor >= 0, status IN ('Agendada', 'Realizada', 'Cancelada'), observacoes, id_medico FK, id_paciente FK) -> inserir 16 consultas respeitando UNIQUE(id_medico, data_hora).
Inclua também 1 comando UPDATE e 1 comando DELETE sobre um registro exclusivamente de teste para validar manipulação de dados (DML).