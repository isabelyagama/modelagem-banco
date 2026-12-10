# Documentação de Uso de IA — Geração de Massa de Dados

## Prompt Utilizado

```text
Crie um script DML em SQL para MySQL 8.0+ para o banco de dados "eleicao_ficticia" utilizando exclusivamente dados fictícios (sem nomes de cargos políticos reais, partidos reais ou títulos de eleitor reais).
Respeite todas as restrições do DDL:
- cargo (codigo_cargo, nome_cargo UNIQUE, salario > 0, numero_vagas UNIQUE >= 1) -> inserir 4 cargos fictícios.
- partido (codigo_partido, sigla UNIQUE, nome UNIQUE, numero UNIQUE BETWEEN 100 AND 999) -> inserir 6 partidos fictícios.
- candidato (numero_candidato PK, nome UNIQUE, codigo_cargo FK, codigo_partido FK) -> inserir 12 candidatos fictícios distribuídos entre os cargos e partidos.
- eleitor (titulo_eleitor PK, nome, zona_eleitoral, sessao_eleitoral) -> inserir 20 eleitores com prefixo FICT-TIT-XXXX.
- voto (titulo_eleitor PK/FK, numero_candidato FK, data_hora_voto) -> inserir 17 votos (deixando 3 eleitores sem voto para testar abstenção).
Inclua também 1 comando UPDATE e 1 comando DELETE sobre um registo exclusivamente de teste.