SELECT
    idCliente,
    qtdePontos,
    CASE
        WHEN qtdePontos <= 500 THEN 'bronze'
        WHEN qtdePontos <= 1000 THEN 'prata'
        WHEN qtdePontos <= 5000 THEN 'ouro'
        WHEN qtdePontos <= 10000 THEN 'diamante'
        ELSE 'perola'
    END AS classe,

    CASE -- cada CASE cria uma coluna, assim criamos uma coluna para 'perola'
        WHEN qtdePontos > 10000 THEN 1
        ELSE 0
    END AS perola

FROM clientes

WHERE perola = 1 -- e aqui filtramos pela coluna 'perola' de valor 1

ORDER BY qtdePontos DESC;


--LIMIT 10

-- Intervalo
-- de 0 a 500       -> bronze
-- de 501 a 1000    -> prata
-- de 1001 a 5000   -> ouro
-- de 5001 a 10000  -> diamante
-- + de 10001       -> perola