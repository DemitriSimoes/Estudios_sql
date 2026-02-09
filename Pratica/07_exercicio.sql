-- Lista de clientes com zero pontos

SELECT
    idCliente,
    qtdePontos
    --(SELECT COUNT(*)
    --FROM clientes
    --WHERE qtdePontos = 0)  AS totalzero

FROM clientes

WHERE qtdePontos = 0

LIMIT 10;

SELECT COUNT(*) AS totalzero

FROM clientes 

WHERE qtdePontos = 0;