-- Quais clientes mais perderam pontos por lovers

SELECT t1.IdCliente,
        count(distinct t1.IdTransacao),
        sum(t1.qtdePontos)
FROM transacoes AS t1
LEFT JOIN transacao_produto AS t2
ON t1.IdTransacao = t2.IdTransacao

LEFT JOIN produtos AS t3
ON t2.IdProduto = t3.IdProduto

WHERE t3.DescCategoriaProduto = 'lovers'

GROUP BY t1.IdCliente

ORDER BY count(distinct t1.IdTransacao) desc
LIMIT 5;