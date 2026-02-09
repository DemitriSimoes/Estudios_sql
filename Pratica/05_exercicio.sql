-- Lista de transacoes que contenha 1 ponto

--.table

SELECT --*,
        idTransacao,
        QtdePontos

FROM transacoes

WHERE QtdePontos = 1

LIMIT 10