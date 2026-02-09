WITH cliente AS (
SELECT IdCliente,
        substr(DtCriacao, 1 ,10) AS dia,
        count(distinct IdTransacao) AS qtd
FROM transacoes
WHERE substr(DtCriacao, 1,10)
BETWEEN '2025-08-25' AND '2025-08-29'
GROUP BY IdCliente, dia
),

sum_lag AS (
SELECT *,
        sum(qtd)
        OVER (PARTITION BY IdCliente
        ORDER BY dia)
        AS acumulado,
        lag(qtd)
        OVER (PARTITION BY IdCliente
        ORDER BY dia)
        AS lag
FROM cliente
)

SELECT *,
        1. * qtd / lag
FROM sum_lag