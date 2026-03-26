# Music Test — SQL Challenge

Projeto desenvolvido como parte de um processo seletivo para uma vaga de Engenharia de Dados.

O objetivo é simples: receber uma base de dados musical, tratá-la, organizá-la dentro de um banco PostgreSQL e responder perguntas analíticas com SQL.

---

## O que foi feito

A base fornecida continha cerca de 2.000 músicas com informações de artista, gênero, ano, streams e outras métricas. O trabalho envolveu:

1. **Limpeza dos dados** com Python antes de qualquer coisa — o arquivo original tinha problemas de formatação que precisaram ser corrigidos
2. **Modelagem no banco** separando os dados em tabelas organizadas
3. **Consultas SQL** respondendo as perguntas do desafio

---

## Estrutura do projeto

```
music_test/
├── data/
│   ├── Music_Test.csv           # Base original
│   └── Music_Test_clean.csv     # Base após limpeza
├── sql/
│   ├── 01_create_staging.sql    # Cria a tabela que recebe o arquivo bruto
│   ├── 02_create_dimensions.sql # Cria as tabelas organizadas
│   ├── 03_import_data.sql       # Carrega os dados no banco
│   └── 04_queries.sql           # Consultas do desafio
├── clean_data.py                # Script de limpeza da base
└── README.md
```

---

## Tecnologias

- Python + Pandas — limpeza dos dados
- PostgreSQL — banco de dados
- VSCode + SQLTools — execução dos scripts

---

## Como rodar

**1. Limpar a base**

```bash
python3 clean_data.py
```

**2. Executar os scripts SQL em ordem**

No VSCode com a extensão SQLTools conectada ao banco `musicdb`:

```
01_create_staging.sql
02_create_dimensions.sql
03_import_data.sql
04_queries.sql
```

> Antes de rodar o `03_import_data.sql`, ajuste o caminho do arquivo CSV na linha do `COPY` para o caminho correto na sua máquina.

---

## Modelagem

Os dados foram separados em três tabelas:

- **`dim_artist`** — lista de artistas únicos com um ID para cada um
- **`dim_genre`** — lista de gêneros únicos com um ID para cada um
- **`fact_streams`** — tabela principal com todas as métricas, referenciando artista e gênero pelos IDs

Essa separação é uma prática comum em projetos de dados — evita repetição de informação e facilita consultas e análises.

---

## Consultas respondidas

| #   | Pergunta                                          |
| --- | ------------------------------------------------- |
| Q3  | Total de streams por gênero                       |
| Q4  | Média de streams por gênero                       |
| Q5  | Total de streams por artista em cada ano          |
| Q6  | Tabela completa com artista e gênero anonimizados |
