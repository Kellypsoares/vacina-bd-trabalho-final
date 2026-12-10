USE VacinacaoDB;
GO

-- Listar todas as tabelas criadas
SELECT name AS Tabela
FROM sys.tables
ORDER BY name;


-- Validar os relacionamentos entre as tabelas
SELECT
    name AS ChaveEstrangeira,
    OBJECT_NAME(parent_object_id) AS TabelaOrigem,
    OBJECT_NAME(referenced_object_id) AS TabelaDestino
FROM sys.foreign_keys
ORDER BY TabelaOrigem;