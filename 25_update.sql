-- esta informações alteradas altera
-- a tabela 'relatorio'
-- se fizer isso diretamente na tabela
-- do banco de dados
-- ja era
-- por isso é importante criar
-- uma tabela nova para esse tipo de
-- alteração

SELECT *
FROM relatorio
WHERE data > '2025-08-25';

UPDATE relatorio
SET transacao = 10000
WHERE data > '2025-08-25'
AND data < '2025-08-30';