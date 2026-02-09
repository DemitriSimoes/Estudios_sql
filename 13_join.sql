SELECT *

FROM transacao_produto

LIMIT 5;

-- LETF JOIN
SELECT *

FROM transacao_produto

LEFT JOIN produtos
-- LEFT JOIN traz todas a linhas
-- da tabela do FROM vinculando
-- com a tabela do JOIN (que esta na direita)
-- entao as linhas que nao tem vinculacao
-- do FROM com o JOIN vao aparecer
-- com o valor NULL
ON transacao_produto.IdProduto = produtos.IdProduto

LIMIT 5;

SELECT t1.*,
        t2.DescNomeProduto
FROM transacao_produto AS t1
LEFT JOIN produtos AS t2
ON t1.IdProduto = t2.IdProduto
LIMIT 5;

-- INNER JOIN
SELECT *

FROM transacao_produto

INNER JOIN produtos
-- INNER JOIN só vai trazer
-- o que der match perfeito
-- nao tem linha NULL
ON transacao_produto.IdProduto = produtos.IdProduto

LIMIT 5;

-- count LETF vs INNER
SELECT 
        --idTransacaoProduto,
        count(idTransacaoProduto) AS qtd
FROM transacao_produto AS t1
LEFT JOIN produtos AS t2
ON t1.IdProduto = t2.IdProduto;

SELECT
        count(idTransacaoProduto)
FROM transacao_produto AS t1
INNER JOIN produtos AS t2
ON t1.IdProduto = t2.IdProduto;

-- count *
SELECT count(*) AS qtdLeft
FROM transacao_produto AS t1
LEFT JOIN produtos AS t2
ON t1.IdProduto = t2.IdProduto;

SELECT count(*) AS qtdInner
FROM transacao_produto AS t1
INNER JOIN produtos AS t2
ON t1.IdProduto = t2.IdProduto;

SELECT
        count(*) AS qtdTotal_t1,
        count(t1.IdTransacaoProduto) AS qtdTotalPK,
        count(t2.IdProduto) AS qtdTotal_t2
FROM transacao_produto AS t1
LEFT JOIN produtos AS t2
ON t1.IdProduto = t2.IdProduto;
