USE VacinacaoDB;
GO

-- Tentar inserir um lote com quantidade superior a 100
INSERT INTO Lote (codigo, dataValidade, quantidade, idVacina)
VALUES ('LOTTESTE', DATEADD(DAY, 90, GETDATE()), 150, 1);
GO