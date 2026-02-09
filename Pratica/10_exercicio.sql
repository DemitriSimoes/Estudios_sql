-- Produtos que terminam com 'Lover'

SELECT
    *
FROM produtos

WHERE DescNomeProduto LIKE '%Lover'

LIMIT 10;

SELECT COUNT(*) AS lover
FROM produtos
WHERE DescNomeProduto LIKE '%Lover';
