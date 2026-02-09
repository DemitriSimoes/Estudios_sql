SELECT IdProduto,
        count(*) AS contagem

FROM transacao_produto

GROUP BY IdProduto
ORDER BY contagem desc
LIMIT 10;

SELECT IdCliente,
        sum(QtdePontos) AS sumapontos

FROM transacoes

WHERE DtCriacao >= '2025-07-01'
AND DtCriacao < '2025-08-01'

GROUP BY IdCliente
HAVING sumapontos >= 4000

ORDER BY sumapontos desc;

SELECT count(distinct IdCliente)
FROM transacoes
WHERE DtCriacao >= '2025-07-01'
AND DtCriacao < '2025-08-01';