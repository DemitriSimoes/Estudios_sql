-- Qual cliente juntou mais ponto positivo em 2025-05?

SELECT IdCliente,
        --DtCriacao,
        sum(QtdePontos) AS sumapontos
FROM transacoes

WHERE DtCriacao >= '2025-05-01'
AND DtCriacao < '2025-06-01'
AND QtdePontos > 0

GROUP BY IdCliente

ORDER BY sumapontos desc

LIMIT 1;

