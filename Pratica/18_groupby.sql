-- Qual valor medio de pontos positivos por dia?

SELECT 
        --QtdePontos,
        --count(substr(DtCriacao, 1, 10)),
        distinct substr(DtCriacao, 1, 10) AS pordia,
        round(avg(QtdePontos), 2)

FROM transacoes

WHERE QtdePontos > 0

GROUP BY pordia;

SELECT 
        sum(QtdePontos) AS pontos,
        count(distinct substr(DtCriacao, 1, 10)) AS dias,
        sum(QtdePontos) / count(distinct substr(DtCriacao, 1, 10)) AS media

FROM transacoes

WHERE QtdePontos > 0;
