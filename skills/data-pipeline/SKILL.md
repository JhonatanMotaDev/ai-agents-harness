---
name: data-pipeline
description: Boas práticas para pipelines com Airflow, S3, Entropy Data e Data Contracts.
---

# Data Pipeline

1. Garanta idempotência nas tasks do Airflow e particionamento claro no S3.
2. Valide schemas e Data Contracts na entrada e saída dos estágios críticos.
3. Separe orquestração (DAG) da lógica de transformação/negócio para facilitar testes unitários.
4. Documente dependências, SLA e comportamento em caso de falha/retry.
