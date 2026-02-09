-- Quem iniciou o curso no primeiro dia
-- em media assistiu quantas aulas

WITH tb_primeiro_dia AS (

SELECT distinct IdCliente,
        substr(DtCriacao, 1,10)
FROM transacoes
WHERE substr(DtCriacao, 1,10) = '2025-08-25'),

tb_todos_dia AS (

SELECT distinct IdCliente,
        substr(DtCriacao, 1,10) AS dias
FROM transacoes
WHERE substr(DtCriacao, 1,10) >= '2025-08-25'
AND substr(DtCriacao, 1,10) <= '2025-08-29'

ORDER BY IdCliente, substr(DtCriacao, 1,10)
),

total_media AS (

SELECT 
        t1.idCliente,
        count(t2.dias) AS total

FROM tb_primeiro_dia AS t1

LEFT JOIN tb_todos_dia AS t2
ON t1.idCliente = t2.idCliente

GROUP BY t1.idCliente

ORDER BY count(dias) desc)

SELECT avg(total),
        max(total),
        min(total)
FROM total_media;