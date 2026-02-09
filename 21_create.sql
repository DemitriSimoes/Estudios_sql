-- Quantidade de transacoes acumuladas
-- ao longo do tempo (por dia)
-- e depois mostrar quando atingiu 100000

DROP TABLE IF EXISTS relatorio;

CREATE TABLE IF NOT EXISTS relatorio AS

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

SELECT *
FROM qtacumulada;

SELECT *
FROM relatorio;
