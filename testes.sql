--.tables

--.schema clientes

SELECT *
FROM clientes
LIMIT 5;

SELECT substr(idCliente, 1,8)|| " " ||qtdePontos
FROM clientes
LIMIT 5;

select length(idCliente)
from clientes
limit 5;