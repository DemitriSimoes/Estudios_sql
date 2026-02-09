-- Qual mes tivemos mais listas de presença assinada

SELECT *
FROM transacoes
LIMIT 5;

SELECT *
FROM transacao_produto
LIMIT 5;

SELECT *
FROM produtos
LIMIT 5;

SELECT 
        t3.DescNomeProduto,  
        substr(t1.DtCriacao, 1, 7) 
        AS mes,
        count(distinct t1.IdTransacao)
        

FROM transacoes AS t1

LEFT JOIN transacao_produto t2
ON t1.IdTransacao = t2.IdTransacao

LEFT JOIN produtos t3
ON t2.IdProduto = t3.IdProduto

WHERE t3.DescNomeProduto 
= 'Lista de presença'

GROUP BY mes

ORDER BY count(distinct t1.IdTransacao) desc;

