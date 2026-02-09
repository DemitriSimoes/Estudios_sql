-- Qual o dia da semana que tem mais pedidos em 2025?

SELECT 
        --DtCriacao,
        --substr(DtCriacao, 1, 10),
        strftime ('%w',date
        (substr (Dtcriacao, 1,10))) AS diadasemana,
        sum(QtdePontos) AS total
        

FROM transacoes

WHERE DtCriacao >= '2025-01-01'
AND Dtcriacao < '2026-0101'
AND QtdePontos < 0

GROUP BY diadasemana

ORDER BY total;


SELECT
        --IdTransacao,
        strftime ('%w', date(substr(DtCriacao, 1, 10)))
        AS diadasema,
        count(IdTransacao) AS qttransacao

FROM transacoes

GROUP BY diadasema

ORDER BY qttransacao;