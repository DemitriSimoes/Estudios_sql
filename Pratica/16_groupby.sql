-- Qual cliente fez mais transações em 2024?

SELECT IdCliente,
        count(*) AS qttranscliente,
        count(distinct IdTransacao)
FROM transacoes
WHERE DtCriacao >= '2024-01-01'
AND DtCriacao < '2025-01-01'

GROUP BY IdCliente

ORDER BY qttranscliente desc

LIMIT 5