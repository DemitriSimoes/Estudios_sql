-- Agregações COUNT (conta os registros de cada linha, se tiver dado repetido vai contar pois está somando todas as linhas

SELECT --*
    count(*) AS numerodelinhas, -- aqui conta todas as linhas
    count(idCliente) AS clientes -- dessa forma verifica se tem valor NULL

FROM clientes;

SELECT 
    count(*) AS email
FROM clientes
WHERE flEmail = 1; -- verifica a quantidade de linhas que tem esse valor da respectiva coluna

SELECT
    count(*) AS twitch
FROM clientes
WHERE flTwitch = 1; -- verifica a quantidade de linhas que tem esse valor da respectiva coluna

SELECT
    count(*) AS youtube
FROM clientes
WHERE flYouTube = 1; -- verifica a quantidade de linhas que tem esse valor da respectiva coluna

-- Agregações DISTINCT (verifica as combinações ÚNICAS de cada linha de acordo com as colunas solicitadas)

SELECT
    distinct flEmail -- tras apenas os valores distintos de cada linha da coluna flEmail
FROM clientes;

SELECT
    distinct flEmail, flTwitch -- tras a combinação dos valores distintos de cada linha de acordo com as colunas (matriz)
FROM clientes;
