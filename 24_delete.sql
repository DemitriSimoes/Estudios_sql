DELETE FROM relatorio
WHERE strftime('%w', data) = '0';

SELECT *
FROM relatorio;