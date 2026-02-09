-- Listar todas as transacoes adicionando uma]
-- coluna nova sinalizando
-- 'alto', 'medio' e 'baixo' para o valor
-- de pontos <10, <500 e >=500

SELECT
    IdTransacao,
    QtdePontos,
    CASE
        WHEN QtdePontos <10 THEN 'baixo'
        WHEN QtdePontos <500 THEN 'medio'
        ELSE 'alto'
    END AS altomediobaixo

FROM transacoes

ORDER BY QtdePontos desc

LIMIT 100;