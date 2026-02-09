-- Selecione produtos que contém 'churn' no nome

SELECT --*
        IdProduto,
        DescNomeProduto

FROM produtos

-- Churn_10pp
-- Churn_2pp
-- Churn_5pp

--WHERE  DescNomeProduto = 'Churn_10pp'
--OR DescNomeProduto = 'Churn_2pp'
--OR DescNomeProduto = 'Churn_5pp';

-- WHERE DescNomeProduto IN ('Churn_10pp', 'Churn_2pp','Churn_5pp');

WHERE DescNomeProduto LIKE 'Churn%';