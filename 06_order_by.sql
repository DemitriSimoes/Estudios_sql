SELECT 
    idCliente,
    qtdePontos

FROM clientes

ORDER BY qtdePontos desc

LIMIT 10;

SELECT
    idCliente,
    qtdePontos,
    DtCriacao

FROM clientes

ORDER BY DtCriacao, qtdePontos desc -- filtrando como criterio de desempate adicionando mais um requisito de ordem

LIMIT 10;

SELECT
    idCliente,
    flTwitch,
    qtdePontos,
    DtCriacao

FROM clientes

WHERE flTwitch = 1 -- utilizando mais um criterio de filtragem 

ORDER BY DtCriacao, qtdePontos DESC

LIMIT 10;