USE VacinacaoDB;
GO

-- Criar tabela temporária global
SELECT *
INTO ##Fabricantes
FROM Fabricante;
GO

-- Consultar os dados da tabela temporária
SELECT * FROM ##Fabricantes;
GO