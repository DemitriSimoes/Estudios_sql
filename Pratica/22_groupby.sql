-- Qual o produto com mais pontos transacionados?

SELECT 
        IdProduto,
        sum(QtdeProduto) AS Qtporproduto,
        sum(vlProduto) AS Valorporproduto,
        sum(QtdeProduto * vlProduto) AS Receitatotal
FROM transacao_produto

GROUP BY 1
ORDER BY 4 desc
LIMIT 5