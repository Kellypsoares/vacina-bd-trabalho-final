USE VacinacaoDB;
GO

-- Identificar ampolas com menos de 10 doses aplicadas
SELECT
    a.idAmpola,
    l.codigo AS CodigoLote,
    v.nome AS Vacina,
    COUNT(vc.idVacinacao) AS DosesAplicadas,
    10 - COUNT(vc.idVacinacao) AS DosesNaoUtilizadas
FROM Ampola a
INNER JOIN Lote l ON a.idLote = l.idLote
INNER JOIN Vacina v ON l.idVacina = v.idVacina
LEFT JOIN Vacinacao vc ON a.idAmpola = vc.idAmpola
GROUP BY
    a.idAmpola,
    l.codigo,
    v.nome
HAVING COUNT(vc.idVacinacao) < 10
ORDER BY a.idAmpola;
GO