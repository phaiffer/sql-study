# Interview Problems

    Prioridade: **P0**

    ## Conceito

    Este módulo revisa Interview Problems para entrevistas de Data Engineer. O foco é escrever SQL legível, explicar o raciocínio e reconhecer padrões de transformação, agregação, validação e modelagem analítica.

    Tópicos cobertos:

    - `second highest salary`
- `nth highest salary`
- `customers without orders`
- `duplicate records`
- `remove duplicate records`
- `latest record per customer`
- `top 3 salaries per department`
- `running total`
- `moving average`
- `month-over-month growth`
- `percentage of total`

    ## Quando usar

    Use este padrão quando precisar transformar dados tabulares, validar qualidade, preparar datasets analíticos, comparar origem e destino, ou responder perguntas de negócio com uma query clara.

    ## Armadilhas comuns

    - Usar `SELECT *` sem necessidade.
    - Não identificar o grão da query antes de fazer joins.
    - Usar `DISTINCT` para esconder duplicatas criadas por modelagem ou join errado.
    - Filtrar uma tabela da direita no `WHERE` e transformar um `LEFT JOIN` em `INNER JOIN` sem perceber.
    - Ignorar `NULL`, ties, divisão por zero e duplicatas.

    ## Diferenças importantes

    PostgreSQL usa `LIMIT`; SQL Server usa `TOP` ou `OFFSET/FETCH`; Snowflake suporta `QUALIFY`, que simplifica filtros sobre window functions. Exemplos principais aqui preferem SQL compatível com PostgreSQL e, quando possível, também próximo de SQLite.

    ## Como explicar em uma entrevista

    Explique primeiro o grão das tabelas, depois a estratégia: filtros, joins, agregações e ordenação. Diga por que escolheu `LEFT JOIN`, `GROUP BY`, CTE ou window function. Feche com casos de borda e complexidade prática, como volume escaneado e risco de multiplicação de linhas.

    ## Perguntas que um entrevistador poderia fazer

    - Como você resolveria isso sem gerar duplicatas?
- Qual é o grão da tabela de saída?
- Onde você aplicaria filtros: antes ou depois da agregação?
- Como NULLs mudam o resultado?

    ## Perguntas rápidas de revisão

    1. Qual é o grão esperado do resultado?
2. Que casos de borda podem quebrar a query?
3. A query preserva linhas sem correspondência quando necessário?
4. Existe risco de duplicação por join?
5. Como você explicaria custo e legibilidade?
