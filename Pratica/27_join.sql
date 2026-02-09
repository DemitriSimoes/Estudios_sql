-- Quais clientes assinaram a lista de presença
-- do dia 2025-08-25

SELECT t1.idCliente,
        substr(t1.DtCriacao, 1,10) AS data,
        t2.IdProduto,
        t3.DescNomeProduto
FROM transacoes AS t1
LEFT JOIN transacao_produto AS t2
ON t1.IdTransacao = t2.idTransacaoProduto
LEFT JOIN produtos AS t3
ON t2.IdProduto = t3.IdProduto

WHERE data >= '2025-08-25'
AND data <= '2025-08-29'
--AND t3.DescNomeProduto = 'Lista de presença
--AND t2.IdProduto = 11
--AND t2.IdProduto NOT NULL

ORDER BY data desc;

--LIMIT 10;