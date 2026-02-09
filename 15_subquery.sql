-- Dos clientes que começaram SQL no primeiro dia
-- quantos chegaram ao fina do 5 dia? 

SELECT count(distinct IdCliente)
FROM transacoes AS t1
WHERE t1.IdCliente IN (

SELECT distinct IdCliente
FROM transacoes
WHERE substr(DtCriacao, 1,10) = '2025-08-25')

AND substr(t1.DtCriacao, 1,10) = '2025-08-29';
