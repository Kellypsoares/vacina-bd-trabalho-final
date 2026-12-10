USE VacinacaoDB;
GO

-- Inserir um fabricante sem vacinas associadas
INSERT INTO Fabricante (nome)
VALUES (N'GSK');
GO

-- Listar todos os fabricantes e vacinas
SELECT
    f.idFabricante,
    f.nome AS Fabricante,
    v.idVacina,
    v.nome AS Vacina
FROM Fabricante f
FULL JOIN Vacina v
    ON f.idFabricante = v.idFabricante;