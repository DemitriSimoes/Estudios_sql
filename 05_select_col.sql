SELECT --*,
        --idCliente,
        qtdePontos,
        qtdePontos + 100, -- criaçao de uma coluna
        qtdePontos * 2 AS pontosDobro, -- para renomear um nome de uma coluna usa-se o 'AS' (Alias)
        Dtcriacao,
        datetime(Dtcriacao) AS data, -- funcao para transformar o texto, string, da data em formato dato
        substr(Dtcriacao, 1,19) AS datasubstring, -- pegando só os 10 primeiros caracteres para transformar a data caso apareça null e não reconheça como data, criando assim uma substring
        date (substr(Dtcriacao, 1,19)) AS datanova,
        strftime ('%w',date (substr (Dtcriacao, 1,10))) AS diadasemana -- pega o dia da semana, começa 0 = domingo


FROM clientes

LIMIT 10