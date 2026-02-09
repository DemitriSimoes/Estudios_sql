-- Lista de clientes com 100 a 200 pontos (incluindo ambos)

SELECT
    idCliente,
    qtdePontos

FROM clientes

WHERE qtdePontos >= 100 AND qtdePontos <= 200

ORDER BY qtdePontos

LIMIT 10;

SELECT COUNT(*) AS entrecem_duzentos

FROM clientes

WHERE qtdePontos >= 100 AND qtdePontos <= 200;

SELECT 
    idCliente,
    qtdePontos

FROM clientes

WHERE qtdePontos BETWEEN 100 AND 200

ORDER BY qtdePontos desc

LIMIT 10;

SELECT COUNT (*) AS betweencem_duzentos

FROM clientes

WHERE qtdePontos BETWEEN 100 AND 200;

