-- Qual o produto mais transacionado?

SELECT 
        IdProduto,
        count(*),
        sum(QtdeProduto),
        sum(vlProduto)

FROM transacao_produto

GROUP BY 1

ORDER BY 2 desc

LIMIT 5;

SELECT *
FROM transacao_produto
LIMIT 5;