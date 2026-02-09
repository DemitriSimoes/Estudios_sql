WITH cliente_dia AS (
    SELECT 
            DISTINCT
            IdCliente,
            substr(DtCriacao, 1,10) AS dtdia
    FROM transacoes
    WHERE substr(DtCriacao, 1,4) = '2025'
),

diasqvolta AS (
    SELECT *,
            lag(dtdia)
            OVER (PARTITION BY IdCliente
            ORDER BY dtdia)
            AS qtdiasqvolta
    FROM cliente_dia
),

diasretornouser AS (
    SELECT *,
            julianday(dtdia) 
            - julianday(qtdiasqvolta) AS diasretorno
    FROM diasqvolta
),

avg_cliente AS (
    SELECT IdCliente,
            avg(diasretorno) AS avgc

    FROM diasretornouser
    GROUP BY IdCliente
)

SELECT avg(avgc)
FROM avg_cliente