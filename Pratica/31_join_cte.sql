-- Dentre os clientes de janeiro 2025
-- quantos assistiram o curso de sql

WITH cliente_enero AS (

SELECT DISTINCT
        IdCliente
FROM transacoes
WHERE substr(DtCriacao, 1,10)
>= '2025-01-01'
AND substr(DtCriacao, 1,10)
< '2025-02-01'
),

cliente_sql AS (

SELECT DiSTINCT
        IdCliente
FROM transacoes
WHERE substr(DtCriacao, 1,10)
BETWEEN '2025-08-25' AND '2025-08-29'
)

SELECT 
        count(t1.idCliente) AS enero,
        count(t2.idCliente) AS sql
FROM cliente_enero AS t1
LEFT JOIN cliente_sql AS t2
ON t1.idCliente = t2.idCliente;