USE VacinacaoDB;
GO

-- Remover a tabela temporária anterior
DROP TABLE IF EXISTS ##Fabricantes;
GO

-- Criar tabela temporária global
SELECT *
INTO ##Fabricantes
FROM Fabricante;
GO

-- Consultar os dados da tabela temporária
SELECT * FROM ##Fabricantes;
GO