-- Qual o dia com maior engajamento
-- de cada aluno que iniciou o curso no dia 1?

WITH inicio AS (

SELECT DISTINCT
        IdCliente
FROM transacoes
WHERE substr(DtCriacao, 1,10) = '2025-08-25'
),

engajamento AS (

SELECT DISTINCT
        t1.idCliente,
        substr(t2.DtCriacao, 1,10) AS dia,
        count(*) AS pontoseng
FROM inicio AS t1
INNER JOIN transacoes AS t2
ON t1.idCliente = t2.idCliente
AND substr(t2.DtCriacao, 1,10)
BETWEEN '2025-08-25' AND '2025-08-29'
GROUP BY t1.idCliente, substr(t2.DtCriacao, 1,10)
),

resposta AS (

SELECT *,
        ROW_NUMBER()
        OVER (PARTITION BY idCliente
        ORDER BY pontoseng desc, dia) AS rn
FROM engajamento
)

SELECT *
FROM resposta
WHERE rn = 1;