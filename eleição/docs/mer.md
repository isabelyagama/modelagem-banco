# MER — Modelo Entidade-Relacionamento (Processo Eleitoral Fictício)

## Entidades e Relacionamentos

- **CARGO (1) —— disputa —— (N) CANDIDATO:** Um cargo possui vários candidatos inscritos; cada candidato concorre a um único cargo.
- **PARTIDO (1) —— filia —— (N) CANDIDATO:** Um partido filia vários candidatos; cada candidato pertence a um único partido.
- **ELEITOR (1) —— deposita —— (0..1) VOTO:** Um eleitor pode registar zero ou um voto; cada voto pertence a um único eleitor.
- **CANDIDATO (1) —— recebe —— (N) VOTO:** Um candidato recebe zero ou vários votos; cada voto direciona-se a um único candidato.

## Diagrama Conceitual (Mermaid)

```mermaid
erDiagram
    CARGO ||--o{ CANDIDATO : possui
    PARTIDO ||--o{ CANDIDATO : filia
    ELEITOR ||--o| VOTO : deposita
    CANDIDATO ||--o{ VOTO : recebe