USE VacinacaoDB;
GO

-- Consultar o registro antes da alteração
SELECT * FROM Lote WHERE idLote = 1;

-- Iniciar a transação
BEGIN TRANSACTION;

UPDATE Lote
SET quantidade = 55
WHERE idLote = 1;

-- Confirmar a alteração
COMMIT;

-- Verificar o registro após o COMMIT
SELECT * FROM Lote WHERE idLote = 1;