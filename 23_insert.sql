
DELETE FROM relatorio;

WITH qtpordia AS (
SELECT 
        substr(DtCriacao, 1,10) AS data,
        count(distinct IdTransacao) AS transacao
FROM transacoes
GROUP BY data
),

qtacumulada AS (
SELECT *,
        sum(transacao)
        OVER (ORDER BY data)
        AS sumtransacao
FROM qtpordia
)

INSERT INTO relatorio

SELECT *
FROM qtacumulada;

SELECT *
FROM relatorio;

