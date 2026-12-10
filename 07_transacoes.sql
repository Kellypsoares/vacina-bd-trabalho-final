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


-- Consultar o registro antes da transação
SELECT * FROM Lote WHERE idLote = 1;

BEGIN TRANSACTION;

UPDATE Lote
SET quantidade = 70
WHERE idLote = 1;

-- Consultar o registro durante a transação
SELECT * FROM Lote WHERE idLote = 1;

-- Desfazer a alteração
ROLLBACK;

-- Verificar o registro após o ROLLBACK
SELECT * FROM Lote WHERE idLote = 1;