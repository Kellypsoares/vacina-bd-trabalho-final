USE VacinacaoDB;
GO

-- Pessoas que receberam vacinas de todos os fabricantes
SELECT p.idPessoa, p.nome
FROM Pessoa p
WHERE NOT EXISTS (
    SELECT 1
    FROM Fabricante f
    WHERE NOT EXISTS (
        SELECT 1
        FROM Vacinacao vc
        INNER JOIN Ampola a ON vc.idAmpola = a.idAmpola
        INNER JOIN Lote l ON a.idLote = l.idLote
        INNER JOIN Vacina v ON l.idVacina = v.idVacina
        WHERE vc.idPessoa = p.idPessoa
          AND v.idFabricante = f.idFabricante
    )
);