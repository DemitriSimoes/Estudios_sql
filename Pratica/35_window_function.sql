-- qual dia da semana mais ativo de cada usuario

WITH userativo AS (
    SELECT 
            --DISTINCT
            IdCliente,
            strftime ('%w', date
            (substr(DtCriacao, 1,10))) 
            AS diasemana,
            count(distinct IdTransacao) AS qtdtr
            
    FROM transacoes
    GROUP BY IdCliente, diasemana
),

rn_ativo AS (
    SELECT *,
            CASE
                WHEN diasemana = '1'
                THEN 'lunes'
                WHEN diasemana = '2'
                THEN 'martes'
                WHEN diasemana = '3'
                THEN 'miercoles'
                WHEN diasemana = '4'
                THEN 'jueves'
                WHEN diasemana = '5'
                THEN 'viernes'
                WHEN diasemana = '6'
                THEN 'sabado'
                ELSE 'domingo'
            END AS semana,
            ROW_NUMBER()
            OVER (PARTITION BY IdCliente
            ORDER BY qtdtr desc)
            AS rn

    FROM userativo
)

SELECT *
FROM rn_ativo
WHERE rn = 1