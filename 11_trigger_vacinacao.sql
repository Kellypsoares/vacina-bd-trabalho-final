USE VacinacaoDB;
GO

-- Criar trigger para atualizar a data de vacinação
CREATE TRIGGER trg_DataVacinacao
ON Vacinacao
AFTER INSERT
AS
BEGIN
    UPDATE Vacinacao
    SET dataVacinacao = GETDATE()
    WHERE idVacinacao IN (
        SELECT idVacinacao
        FROM inserted
    );
END;
GO



-- Inserir uma vacinação com uma data antiga
INSERT INTO Vacinacao
(dataVacinacao, idPessoa, idVacinador, idAmpola)
VALUES
('2025-01-01', 15, 1, 8);
GO

-- Verificar a última vacinação inserida
SELECT TOP 1 *
FROM Vacinacao
ORDER BY idVacinacao DESC;