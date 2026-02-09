-- quantidade de usuarios cadastrados
-- ao longo do tempo

WITH qtclientdia AS (
    SELECT 
            substr(DtCriacao, 1,10) AS data,
            count(DISTINCT IdCliente) AS qtclient
    FROM clientes
    GROUP BY data
)

SELECT *,
        sum(qtclient)
        OVER (ORDER BY data)
        AS sumclient
FROM qtclientdia