-- lista de pedidos realizados durante o final de semana

SELECT 
    IdTransacao,
    DtCriacao,
    strftime ('%w',date (substr (Dtcriacao, 1,10)))  AS diadasemana

FROM transacoes

-- WHERE strftime ('%w',date (substr (Dtcriacao, 1,10))) IN ('6','0') 
WHERE diadasemana IN ('6','0')

LIMIT 100