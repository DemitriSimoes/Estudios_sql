--Quantidade de transacoes historicas
--(vida, d7,d14, d28, d56)

-- Dias desde a ultima transacao

-- Idade da base

-- Saldo de pontos atual

-- Produto mais usado (vida, d7, d14, d28, d56)

-- Dia da semana mais ativo (d28)

-- Periodo do dia mais ativo

-- Engajamento D28 versus Vida

WITH tb_transacao AS (
    SELECT 
            IdTransacao,
            IdCliente,
            QtdePontos,
            datetime(substr(DtCriacao, 1,19)) 
            AS data,
            julianday('now')
            - julianday(substr(DtCriacao, 1,19))
            AS difdata,
            CAST(strftime('%H',substr(DtCriacao,1,19)) AS INTEGER) AS periodo
            
    FROM transacoes
    --WHERE data < '2025-07-01' -- muda toda a estatística em relação a data
),

tb_cliente AS (
    SELECT idCliente,
            julianday('now') - julianday(substr(DtCriacao, 1,19))
            AS qtcriacao
    FROM clientes
),

tb_trtransacao AS (
    SELECT 
            IdCliente,
            count(IdTransacao) AS qtvida,
            count(CASE WHEN difdata <= 7
                    THEN IdTransacao END) AS qtvida7,
            count(CASE WHEN difdata <= 14
                    THEN IdTransacao END) AS qtvida14,
            count(CASE WHEN difdata <= 28
                    THEN IdTransacao END) AS qtvida28,
            count(CASE WHEN difdata <= 56
                    THEN IdTransacao END) AS qtvida56,
            sum(QtdePontos) AS saldo,
            sum(CASE WHEN QtdePontos > 0
                THEN QtdePontos END) AS pontopos,
            sum (CASE WHEN QtdePontos > 0 
                AND difdata <=  7 THEN QtdePontos ELSE 0 END) 
                AS pontopos7,
            sum (CASE WHEN QtdePontos > 0 
                AND difdata <= 14 THEN QtdePontos ELSE 0 END)
                AS pontopos14,
            sum (CASE WHEN QtdePontos > 0 
                AND difdata <= 28 THEN QtdePontos ELSE 0 END)
                AS pontopos28,
            sum (CASE WHEN QtdePontos > 0 
                AND difdata <= 56 THEN QtdePontos ELSE 0 END)
                AS pontopos56,
            sum(CASE WHEN QtdePontos < 0
                THEN QtdePontos ELSE 0 END) AS pontosneg,  
            sum (CASE WHEN QtdePontos < 0 
                AND difdata <=  7 THEN QtdePontos ELSE 0 END) 
                AS pontoneg7,
            sum (CASE WHEN QtdePontos < 0 
                AND difdata <= 14 THEN QtdePontos ELSE 0 END)
                AS pontoneg14,
            sum (CASE WHEN QtdePontos < 0 
                AND difdata <= 28 THEN QtdePontos ELSE 0 END)
                AS pontoneg28,
            sum (CASE WHEN QtdePontos < 0 
                AND difdata <= 56 THEN QtdePontos ELSE 0 END)
                AS pontoneg56,  
            min(difdata) AS ultimatr
            
    FROM tb_transacao
    GROUP BY IdCliente
),

tb_trproduto AS (
        SELECT t1.*,
                t3.DescNomeProduto,
                t3.DescCategoriaProduto
        FROM tb_transacao AS t1
        LEFT JOIN transacao_produto AS t2
        ON t1.IdTransacao = t2.IdTransacao
        LEFT JOIN produtos AS t3
        ON t2.IdProduto = t3.IdProduto
),

tb_clienteprod AS (
        SELECT 
                IdCliente,
                DescNomeProduto,
                count(*) AS prodvida,
                count(CASE WHEN difdata <= 7 THEN IdTransacao END) prod7,
                count(CASE WHEN difdata <= 14 THEN IdTransacao END) prod14,
                count(CASE WHEN difdata <= 28 THEN IdTransacao END) prod28,
                count(CASE WHEN difdata <= 56 THEN IdTransacao END) prod56
        FROM tb_trproduto
        GROUP BY IdCliente, DescNomeProduto
),

tb_clientepro_rn AS (
SELECT *,
        ROW_NUMBER()
        OVER (PARTITION BY IdCliente ORDER BY prodvida desc) AS rnvida,
        ROW_NUMBER()
        OVER (PARTITION BY IdCliente ORDER BY prod7 desc) AS rn7,
        ROW_NUMBER()
        OVER (PARTITION BY IdCliente ORDER BY prod14 desc) AS rn14,
        ROW_NUMBER()
        OVER (PARTITION BY IdCliente ORDER BY prod28 desc) AS rn28,
        ROW_NUMBER()
        OVER (PARTITION BY IdCliente ORDER BY prod56 desc) AS rn56
FROM tb_clienteprod
),

tb_clientesemana AS (
        SELECT IdCliente,
                strftime('%w', data) AS diasem,
                count(*) AS qtd
        FROM tb_transacao
        WHERE difdata <= 28
        GROUP BY IdCliente, diasem
),

tb_clientesem_rn AS (
        SELECT *,
                ROW_NUMBER()
                OVER (PARTITION BY IdCliente ORDER BY qtd desc) AS rn
        FROM tb_clientesemana
),

tb_clienteperiodo AS (
        SELECT --IdTransacao,
                IdCliente,
                CASE 
                        WHEN periodo BETWEEN 7 AND 12 THEN 'manha'
                        WHEN periodo BETWEEN 13 AND 18 THEN 'tarde'
                        WHEN periodo BETWEEN 19 AND 23 THEN 'noite'
                        ELSE 'madrugada'
                END AS periodos,
                count(IdTransacao) AS tot
        FROM tb_transacao
        WHERE difdata <= 28
        GROUP BY 1,2
),

tb_clienteperiodo_rn AS (
        SELECT *,
                ROW_NUMBER()
                OVER (PARTITION BY IdCliente ORDER BY tot desc)
                AS rnsem
        FROM tb_clienteperiodo
),

tb_join AS (
        SELECT t1.*,
                t2.qtcriacao,
                t3.DescNomeProduto AS produtovida,
                t4.DescNomeProduto AS prodvida7,
                t5.DescNomeProduto AS prodvida14,
                t6.DescNomeProduto AS prodvida28,
                t7.DescNomeProduto AS prodvida56,
                COALESCE(t8.diasem, -1) AS diasemana,
                COALESCE(t9.periodos, 'sem_info') AS periodos

        FROM tb_trtransacao AS t1
        LEFT JOIN tb_cliente AS t2
        ON t1.IdCliente = t2.idCliente

        LEFT JOIN tb_clientepro_rn AS t3
        ON t1.IdCliente = t3.IdCliente
        AND t3.rnvida = 1

        LEFT JOIN tb_clientepro_rn AS t4
        ON t1.IdCliente = t4.IdCliente
        AND t4.rn7 = 1

        LEFT JOIN tb_clientepro_rn AS t5
        ON t1.IdCliente = t5.IdCliente
        AND t5.rn14 = 1

        LEFT JOIN tb_clientepro_rn AS t6
        ON t1.IdCliente = t6.IdCliente
        AND t6.rn28 = 1

        LEFT JOIN tb_clientepro_rn AS t7
        ON t1.IdCliente = t7.IdCliente
        AND t7.rn56 = 1

        LEFT JOIN tb_clientesem_rn AS t8
        ON t1.IdCliente = t8.IdCliente
        AND t8.rn = 1

        LEFT JOIN tb_clienteperiodo_rn AS t9
        ON t1.IdCliente = t9.IdCliente
        AND t9.rnsem = 1
)

SELECT *,
        1. * qtvida28/qtvida AS engaj28
FROM tb_join;