-- saldo de pontos acumulados de cada usuario

WITH qtpontoclient AS (
    SELECT  
            IdCliente,
            substr(DtCriacao, 1,10) AS dia,
            sum(QtdePontos) pontos,
            sum(CASE WHEN QtdePontos > 0
            THEN QtdePontos 
            ELSE 0
            END) AS pontospositivo
    FROM transacoes
    GROUP BY IdCliente, dia
)

SELECT *,
        sum(pontos)
        OVER (PARTITION BY IdCliente
        ORDER BY dia)
        AS somadia,
        sum(pontospositivo)
        OVER (PARTITION BY IdCliente
        ORDER BY dia)
        AS somapontospos
FROM qtpontoclient