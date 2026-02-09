-- Lista de transação com 'Resgatar ponei'

SELECT *

FROM transacao_produto

WHERE --IdProduto = 15 -- LIKE '%ponei%'
    IdProduto IN (SELECT IdProduto
    FROM produtos
    WHERE DescNomeProduto = 'Resgatar Ponei')
LIMIT 10;

SELECT COUNT(*) AS resgatarponei

FROM transacao_produto

WHERE IdProduto IN 
    (SELECT IdProduto
    FROM produtos
    WHERE DescNomeProduto = 'Resgatar Ponei');


