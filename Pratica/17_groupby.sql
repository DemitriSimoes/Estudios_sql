-- Quantos produtos são de RPG

SELECT DescCategoriaProduto,
        count(*) AS qtd
FROM produtos

GROUP BY DescCategoriaProduto

ORDER BY qtd desc