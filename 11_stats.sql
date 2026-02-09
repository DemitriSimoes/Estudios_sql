SELECT avg(qtdePontos), -- avg calcula a média de pontos
       round(avg(qtdePontos), 2) AS mediaarredonda, -- round arredonda para casas decimais
       min(qtdePontos),
       max(qtdePontos),
       sum(flTwitch)
FROM clientes;
--LIMIT 10;