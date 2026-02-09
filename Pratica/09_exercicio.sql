-- Lista de produtos que começa com 'venda de'

SELECT
    IdProduto,
    DescNomeProduto

FROM produtos

WHERE DescNomeProduto LIKE 'venda de%'

LIMIT 100;

SELECT COUNT (*) AS vendade

FROM produtos

WHERE DescNomeProduto LIKE 'venda de%';
