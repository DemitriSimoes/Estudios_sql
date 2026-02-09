-- ROW_NUMBER()
--        OVER (PARTITION BY idCliente
--        ORDER BY pontoseng desc, dia)
--        AS rn

WITH sumario_dias AS (
SELECT 
        substr(DtCriacao, 1,10) AS pordia,
        --count(distinct IdCliente),
        count(distinct IdTransacao) AS qtdia
FROM transacoes
WHERE substr(DtCriacao, 1,10)
BETWEEN '2025-08-25' AND '2025-08-29'
GROUP BY pordia
)

SELECT *,
        sum(qtdia)
                OVER (
                ORDER BY qtdia)
                AS qtrelativaacumulada
FROM sumario_dias;

