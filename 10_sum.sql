SELECT sum(QtdePontos)

FROM transacoes

WHERE
    DtCriacao >= '2025-07-01'
    AND DtCriacao < '2025-08-01'
    AND QtdePontos > 0 -- soma os valores só positivos

LIMIT 10;

SELECT sum(QtdePontos)

FROM transacoes

WHERE DtCriacao >= '2025-07-01'
        AND DtCriacao < '2025-08-01'
        AND QtdePontos < 0; -- soma os valores só negativos


SELECT sum(QtdePontos)
FROM transacoes
WHERE DtCriacao >= '2025-07-01'
        AND DtCriacao < '2025-08-01';

SELECT --idTransacao,
        --DtCriacao,
        sum(QtdePontos),
        sum(CASE
            WHEN QtdePontos > 0 THEN QtdePontos
            -- ELSE 0 ( não tem necessidade de colocar o zero porque aloca mais memoria e quando for usar o count ele vai considerar)
        END) AS pontospositivos,
        sum(CASE
            WHEN QtdePontos < 0 THEN QtdePontos
        END) AS pontosnegativos,
        count(CASE
            WHEN QtdePontos < 0 THEN QtdePontos
        END) AS transacoesnegativas,
        count(CASE
            WHEN QtdePontos < 0 THEN QtdePontos
            ELSE 0 -- (no COUNT conta todas as linhas com valores e quando colocar o valor zero e considerado, diferente de NULL que não considera)
        END) AS transacoesnegativas2
FROM transacoes
WHERE DtCriacao >= '2025-07-01'
AND DtCriacao < '2025-08-01'

ORDER BY QtdePontos;
--LIMIT 10;