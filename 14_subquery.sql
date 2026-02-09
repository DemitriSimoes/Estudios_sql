
SELECT 
        --t1.IdTransacao,
        count(distinct t1.idTransacaoProduto),
        sum(t1.QtdeProduto),
        sum(t1.vlProduto)

FROM transacao_produto AS t1

WHERE t1.IdProduto IN (

SELECT IdProduto
FROM produtos
WHERE DescNomeProduto = 'Resgatar Ponei')

--GROUP BY t1.IdTransacao

LIMIT 10;