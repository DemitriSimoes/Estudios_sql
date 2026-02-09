SELECT
    DescNomeProduto,
    DescCategoriaProduto

FROM 
    produtos
WHERE -- FILTRAGEM DE DADOS, POR LINHA, NOME DA COLUNA RECEBE QUAL DADO QUER FILTRAR OU OUTRO CONDIÇÃO COMO >,<,= ETC
    DescCategoriaProduto = 'rpg'

LIMIT 10