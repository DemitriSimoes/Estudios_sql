-- Como foi a curva do churn do curso do sql?

SELECT 
        substr(DtCriacao, 1,10) AS dias,
        count(distinct idCliente) AS qtdcliente
FROM transacoes
WHERE substr(DtCriacao, 1,10)
>= '2025-08-25'
AND substr(DtCriacao, 1,10)
<= '2025-08-29'
GROUP BY dias;




WITH inicio_sql AS (
SELECT distinct IdCliente,
        substr(DtCriacao, 1,10) AS diainicial
FROM transacoes
where substr(DtCriacao, 1,10)
= '2025-08-25'
),

tb_join AS (

SELECT 
        substr(t2.DtCriacao, 1,10) AS dias,
        count(distinct t1.idCliente) AS qtdcliente,
        1. * count(distinct t1.idCliente)
        / (select count(*) from inicio_sql) 
        AS relacaocom452_retencao,
        1 - 1.* count(distinct t1.idCliente)
        / (select count(*) from inicio_sql)
        AS valorchurn
FROM inicio_sql AS t1
LEFT JOIN transacoes AS t2
ON t1.idCliente = t2.idCliente
WHERE substr(t2.DtCriacao, 1,10)
>= '2025-08-25'
AND substr(t2.DtCriacao, 1,10)
<= '2025-08-29'
GROUP BY dias;
)

SELECT *
FROM tb_join;