-- Clientes mais antigos tem mais frequencia de transacao?

SELECT 
        t1.IdTransacao,
        t1.idCliente,
        substr(t1.DtCriacao, 1, 7),
        sum(t2.QtdeProduto)
FROM transacoes AS t1
LEFT JOIN transacao_produto AS t2
ON t1.IdTransacao = t2.IdTransacao

GROUP BY t1.idCliente

--ORDER BY substr(t1.DtCriacao,1 ,7),
ORDER BY sum(t2.QtdeProduto) desc
LIMIT 100;