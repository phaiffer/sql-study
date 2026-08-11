# SQL Interview Study for Data Engineer Roles

    Repositório de revisão rápida de SQL para entrevistas técnicas de Data Engineering. O foco é SQL prático: filtros, agregações, joins, CTEs, window functions, deduplicação, qualidade de dados, cargas incrementais e performance.

    ## Prioridades

    - **P0**: essencial para entrevistas.
    - **P1**: importante para pipelines e produção.
    - **P2**: útil para completar repertório e discutir arquitetura.

    ## Ordem recomendada de estudo

    1. `01_sql_basics` - SQL Basics (P0)
2. `02_select_filtering` - Select and Filtering (P0)
3. `03_nulls_boolean_logic` - NULLs and Boolean Logic (P0)
4. `04_aggregations` - Aggregations (P0)
5. `05_group_by_having` - GROUP BY and HAVING (P0)
6. `06_joins` - Joins (P0)
7. `07_subqueries` - Subqueries (P1)
8. `08_ctes` - CTEs (P0)
9. `09_case_conditional_logic` - CASE and Conditional Logic (P0)
10. `10_set_operations` - Set Operations (P2)
11. `11_string_functions` - String Functions (P1)
12. `12_numeric_functions` - Numeric Functions (P2)
13. `13_date_time` - Date and Time (P1)
14. `14_window_functions` - Window Functions (P0)
15. `15_ranking_functions` - Ranking Functions (P0)
16. `16_lag_lead` - LAG and LEAD (P1)
17. `17_deduplication` - Deduplication (P0)
18. `18_top_n_per_group` - Top N per Group (P0)
19. `19_running_totals` - Running Totals (P0)
20. `20_data_quality_queries` - Data Quality Queries (P0)
21. `21_data_transformations` - Data Transformations (P0)
22. `22_incremental_loads` - Incremental Loads (P1)
23. `23_scd_patterns` - SCD Patterns (P2)
24. `24_query_performance` - Query Performance (P1)
25. `25_indexes_execution_plans` - Indexes and Execution Plans (P1)
26. `26_transactions` - Transactions (P2)
27. `27_ddl_dml` - DDL and DML (P2)
28. `28_interview_problems` - Interview Problems (P0)
29. `29_data_engineering_problems` - Data Engineering Problems (P0)
30. `30_mock_tests` - Mock Tests (P0)

    ## Como usar os datasets

    Use `datasets/schema.sql` e `datasets/sample_data.sql` como base para os exemplos. Os exemplos principais preferem PostgreSQL-compatible SQL. Quando usar SQLite, valide apenas queries compatíveis.

    ## Como executar/testar queries

    PostgreSQL:

    ```bash
    psql -d your_database -f datasets/schema.sql
    psql -d your_database -f datasets/sample_data.sql
    psql -d your_database -f 04_aggregations/examples.sql
    ```

    SQLite, quando disponível:

    ```bash
    sqlite3 study.db < datasets/schema.sql
    sqlite3 study.db < datasets/sample_data.sql
    ```

    ## Checklist de revisão

    - [ ] SQL Basics (P0)
- [ ] Select and Filtering (P0)
- [ ] NULLs and Boolean Logic (P0)
- [ ] Aggregations (P0)
- [ ] GROUP BY and HAVING (P0)
- [ ] Joins (P0)
- [ ] Subqueries (P1)
- [ ] CTEs (P0)
- [ ] CASE and Conditional Logic (P0)
- [ ] Set Operations (P2)
- [ ] String Functions (P1)
- [ ] Numeric Functions (P2)
- [ ] Date and Time (P1)
- [ ] Window Functions (P0)
- [ ] Ranking Functions (P0)
- [ ] LAG and LEAD (P1)
- [ ] Deduplication (P0)
- [ ] Top N per Group (P0)
- [ ] Running Totals (P0)
- [ ] Data Quality Queries (P0)
- [ ] Data Transformations (P0)
- [ ] Incremental Loads (P1)
- [ ] SCD Patterns (P2)
- [ ] Query Performance (P1)
- [ ] Indexes and Execution Plans (P1)
- [ ] Transactions (P2)
- [ ] DDL and DML (P2)
- [ ] Interview Problems (P0)
- [ ] Data Engineering Problems (P0)
- [ ] Mock Tests (P0)

    ## Ordem lógica de execução de SQL

    `FROM/JOIN` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `SELECT` -> `WINDOW` -> `ORDER BY` -> `LIMIT/OFFSET`.

    ## Cheat Sheet de Entrevista

    - `WHERE` filtra linhas antes da agregação; `HAVING` filtra grupos depois da agregação.
    - `INNER JOIN` retorna matches; `LEFT JOIN` preserva todas as linhas da esquerda.
    - `UNION` remove duplicados; `UNION ALL` preserva duplicados e costuma ser mais barato.
    - `ROW_NUMBER` sempre gera sequência única; `RANK` deixa gaps em empates; `DENSE_RANK` não deixa gaps.
    - `GROUP BY` reduz linhas; window function mantém o grão original.
    - CTE melhora leitura; subquery pode ser suficiente para lógica curta.
    - `IN` é simples para listas; `EXISTS` costuma ser robusto para existência correlacionada.
    - `DELETE` remove linhas com log; `TRUNCATE` esvazia tabela; `DROP` remove a tabela.
    - `COUNT(*)` conta linhas; `COUNT(column)` ignora `NULL`.
    - `PRIMARY KEY` identifica a linha; `UNIQUE` garante unicidade, mas pode permitir `NULL` conforme dialeto.
    - `NULL` é ausência de valor; empty string é texto vazio.
    - OLTP otimiza transações pequenas; OLAP otimiza leitura analítica e agregações.

    ## SQL patterns every Data Engineer should recognize

    ### 1. Aggregation by key
Problema: resumir métricas por entidade. Solução: `GROUP BY customer_id`. Quando usar: totais por cliente, país ou produto. Armadilha: misturar colunas não agregadas. Entrevista: explique o grão da saída.

### 2. Anti join
Problema: clientes sem pedidos. Solução: `LEFT JOIN ... WHERE right.id IS NULL` ou `NOT EXISTS`. Armadilha: filtrar a direita no `WHERE`. Entrevista: diga que preserva a esquerda.

### 3. Deduplication
Problema: múltiplas versões por chave. Solução: `ROW_NUMBER() OVER (PARTITION BY business_key ORDER BY updated_at DESC)`. Armadilha: critério não determinístico. Entrevista: explique o tie-breaker.

### 4. Latest record per entity
Problema: obter estado atual. Solução: rankear por timestamp descendente. Armadilha: timestamps iguais. Entrevista: cite `updated_at` e `ingestion_timestamp`.

### 5. Top N per group
Problema: melhores itens por categoria. Solução: `RANK` ou `ROW_NUMBER` particionado. Armadilha: ties. Entrevista: escolha ranking conforme regra de empate.

### 6. Running total
Problema: métrica acumulada. Solução: `SUM(amount) OVER (PARTITION BY key ORDER BY date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)`. Armadilha: frame padrão. Entrevista: explique ordem e frame.

### 7. Previous record
Problema: comparar linha atual com anterior. Solução: `LAG()`. Armadilha: primeira linha sem anterior. Entrevista: mencione `NULL` inicial.

### 8. Incremental filter
Problema: carregar só mudanças. Solução: `WHERE updated_at > watermark`. Armadilha: late-arriving data. Entrevista: proponha janela sobreposta.

### 9. Data-quality duplicate check
Problema: validar unicidade. Solução: `GROUP BY key HAVING COUNT(*) > 1`. Armadilha: chave de negócio errada. Entrevista: confirme a definição de duplicata.

### 10. Source-target reconciliation
Problema: comparar origem e destino. Solução: row counts, sums e checks por dia/chave. Armadilha: granularidades diferentes. Entrevista: compare no mesmo grão.

### 11. Conditional aggregation
Problema: métricas segmentadas. Solução: `SUM(CASE WHEN status = 'paid' THEN amount ELSE 0 END)`. Armadilha: esquecer `ELSE 0`. Entrevista: explique pivoteamento simples.

### 12. Percentage of total
Problema: participação no total. Solução: dividir métrica por `SUM(metric) OVER ()`. Armadilha: divisão por zero. Entrevista: use `NULLIF`.

### 13. Finding gaps
Problema: sequências ausentes. Solução: comparar valor atual com `LAG`. Armadilha: ordenação incorreta. Entrevista: defina a sequência esperada.

### 14. Raw/staging/dimension/fact joins
Problema: preparar dataset analítico. Solução: limpar raw, deduplicar staging, juntar dimensões e agregar fatos. Armadilha: multiplicar fatos por dimensão duplicada. Entrevista: valide chaves antes do join.

    ## Erros comuns em entrevistas

    - Usar `= NULL`.
    - Transformar `LEFT JOIN` em `INNER JOIN` sem perceber por causa do `WHERE`.
    - Gerar duplicatas através de join many-to-many.
    - Usar `DISTINCT` para esconder problema de modelagem ou join.
    - Esquecer `GROUP BY`.
    - Confundir `WHERE` e `HAVING`.
    - Usar window function sem entender `PARTITION BY`.
    - Deduplicar sem critério determinístico.
    - Dividir por zero.
    - Ignorar `NULL`.
    - Não considerar ties.
    - Não pensar em volume de dados.
    - Usar `SELECT *`.
    - Ordenar dados sem necessidade.
    - Esquecer que `UNION` remove duplicados.
    - Não explicar assumptions.

    ## How to think during a SQL interview

    1. Clarify expected result and grain.
    2. Identify table relationships and keys.
    3. Decide filters before joins where possible.
    4. Choose aggregation, CTE, subquery or window function.
    5. Handle NULLs, duplicates, ties and division by zero.
    6. Explain dialect differences if syntax is not ANSI.
    7. Discuss performance: scanned data, joins, indexes, partitions and unnecessary sorts.

    ## Useful English phrases for SQL live coding

    - "Let me first clarify the expected result."
    - "I'll start by identifying the grain of each table."
    - "Before joining these tables, I want to check the relationship between the keys."
    - "I'm using a LEFT JOIN because I want to preserve all records from the left-hand side."
    - "I'm using ROW_NUMBER to identify the most recent record for each business key."
    - "I'm partitioning by customer_id so the ranking restarts for each customer."
    - "I'll use a CTE here to make the transformation easier to read."
    - "This query scans the data once and then aggregates by customer."
    - "I would also validate whether this join can introduce duplicate rows."
    - "For a production workload, I would inspect the execution plan and the amount of data being scanned."
    - "One edge case we should consider is NULL values."
