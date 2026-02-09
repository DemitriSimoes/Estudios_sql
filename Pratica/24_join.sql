-- Em 2024 quantas transacoes de lovers tivemos?

SELECT count(*),
        --t2.*,
        t3.DescCategoriaProduto
FROM transacoes AS t1
LEFT JOIN transacao_produto AS t2
ON t1.IdTransacao = t2.IdTransacao

LEFT JOIN produtos AS t3
ON t2.IdProduto = t3.IdProduto

WHERE t1.DtCriacao >= '2024-01-01'
AND t1.DtCriacao < '2025-01-01'

GROUP BY t3.DescCategoriaProduto;

SELECT *
FROM produtos
LIMIT 5;

SELECT *
FROM transacao_produto
LIMIT 5;

SELECT count(*),
        --t2.*,
        t3.DescCategoriaProduto
FROM transacoes AS t1
LEFT JOIN transacao_produto AS t2
ON t1.IdTransacao = t2.IdTransacao

LEFT JOIN produtos AS t3
ON t2.IdProduto = t3.IdProduto

--WHERE t1.DtCriacao >= '2024-01-01'
--AND t1.DtCriacao < '2025-01-01'

GROUP BY t3.DescCategoriaProduto
HAVING count(*) < 1000

ORDER BY count(*) desc;