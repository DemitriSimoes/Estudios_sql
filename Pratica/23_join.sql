-- Qual categoria tem produtos mais vendidos?

SELECT *
FROM produtos
LIMIT 5;

SELECT 
        --t1.IdProduto,
        sum(t1.QtdeProduto),
        sum(t1.vlProduto),
        sum(t1.QtdeProduto * t1.vlProduto) AS receita,
        t2.DescCategoriaProduto
FROM transacao_produto AS t1
LEFT JOIN produtos AS t2
ON t1.IdProduto = t2.IdProduto -- aqui nem sempre pode ser o mesmo nome, mas tem que ser a relação entre elas

GROUP BY t2.DescCategoriaProduto

ORDER BY receita desc;


SELECT --t1.idTransacao,
        count(*) AS qtd,
        t2.DescCategoriaProduto
FROM transacao_produto AS t1
LEFT JOIN produtos AS t2
ON t1.IdProduto = t2.IdProduto
GROUP BY t2.DescCategoriaProduto
ORDER BY qtd desc;