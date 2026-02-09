.tables

SELECT -- PARA SELECIONAR COLUNAS
    idCliente, 
    qtdePontos,
    Dtcriacao 
FROM clientes -- SELECIONA TABELA
LIMIT 10; -- PARA SELECIONAR LINHAS E SEMPRE COLOCADO NO FINAL

SELECT *
FROM produtos
LIMIT 10;

SELECT *
FROM transacao_produto
LIMIT 10;

SELECT *
FROM transacoes
LIMIT 10;
