# Reusable SQL Dataset

Este dataset é pequeno e foi criado para praticar entrevistas de SQL para Data Engineer sem depender de infraestrutura externa.

## Tabelas

- `customers`: clientes, países e data de criação.
- `orders`: pedidos com status, valores, NULLs e clientes sem pedidos.
- `employees` e `departments`: salários, ties e rankings por departamento.
- `transactions`: múltiplas transações por cliente.
- `raw_events`: duplicatas, atualizações, eventos atrasados e chaves órfãs.
- `products` e `sales`: fatos, dimensões, receita por categoria e chaves sem correspondência.

## Uso sugerido

Em PostgreSQL:

```bash
psql -d your_database -f datasets/schema.sql
psql -d your_database -f datasets/sample_data.sql
```

Em SQLite, muitas queries funcionam, mas tipos como `VARCHAR`, `NUMERIC` e `TIMESTAMP` têm semântica mais flexível.
