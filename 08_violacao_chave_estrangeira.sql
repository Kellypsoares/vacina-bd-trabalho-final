USE VacinacaoDB;
GO

-- Tentar inserir uma vacina com fabricante inexistente
INSERT INTO Vacina (nome, tipo, idFabricante)
VALUES (N'Vacina Teste', N'Teste', 999);