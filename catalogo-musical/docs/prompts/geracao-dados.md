# Documentação de Uso de IA — Geração de Massa de Dados

## Prompt Utilizado

```text
Crie um script DML em SQL para MySQL 8.0+ para o banco de dados "catalogo_musical" contendo apenas dados fictícios.
Respeite as tabelas e restrições do DDL:
- genero (id_genero, nome UNIQUE) -> inserir 5 gêneros musicais fictícios/genéricos.
- artista (id_artista, nome, pais_origem, ano_formacao >= 1900, ativo) -> inserir 6 artistas fictícios.
- album (id_album, titulo, ano_lancamento >= 1900, tipo IN ('Estudio', 'Ao Vivo', 'EP', 'Coletanea'), id_artista FK) -> inserir 8 álbuns fictícios.
- faixa (id_faixa, numero_faixa, titulo, duracao_segundos > 0, reproducoes >= 0, id_album FK, id_genero FK) -> inserir 20 faixas respeitando UNIQUE(id_album, numero_faixa).
Inclua também 1 comando UPDATE e 1 comando DELETE sobre um registro exclusivamente de teste para validar manipulação de dados (DML).