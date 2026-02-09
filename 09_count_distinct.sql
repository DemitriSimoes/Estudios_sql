SELECT *

FROM transacoes

WHERE 
    DtCriacao >= '2025-07-01' AND 
    DtCriacao< '2025-08-01'

LIMIT 10;

SELECT 
    count(*), -- quantas transacoes tiveram em julho de 2025
    count(distinct idTransacao), -- quantas transacoes tiveram em julho de 2025 (chave primaria)
    count(IdCliente), -- mostra a quantidade de linhas que tem em IdClientes no mes de julho e não únicos
    count(distinct IdCliente) -- quantos clientes DISTINTOS transacionaram em julho de 2025
FROM transacoes
WHERE
    DtCriacao >= '2025-07-01' AND
    DtCriacao < '2025-08-01';

SELECT
    COUNT(*) AS totallinhas
FROM transacoes;