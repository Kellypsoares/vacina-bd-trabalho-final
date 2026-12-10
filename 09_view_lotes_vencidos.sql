USE VacinacaoDB;
GO

-- Criar uma view com os lotes vencidos
CREATE VIEW vw_LotesVencidos AS
SELECT *
FROM Lote
WHERE dataValidade < CAST(GETDATE() AS DATE);
GO

-- Consultar a view
SELECT * FROM vw_LotesVencidos;