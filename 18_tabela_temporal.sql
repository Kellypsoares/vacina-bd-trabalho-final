USE VacinacaoDB;
GO

CREATE TABLE FabricanteTemporal (
    idFabricante INT PRIMARY KEY,
    nome NVARCHAR(150) NOT NULL,

    InicioVigencia DATETIME2 GENERATED ALWAYS AS ROW START NOT NULL,
    FimVigencia DATETIME2 GENERATED ALWAYS AS ROW END NOT NULL,

    PERIOD FOR SYSTEM_TIME (InicioVigencia, FimVigencia)
)
WITH (
    SYSTEM_VERSIONING = ON (
        HISTORY_TABLE = dbo.FabricanteHistorico
    )
);
GO

INSERT INTO FabricanteTemporal (idFabricante, nome)
VALUES (1, N'Pfizer');

WAITFOR DELAY '00:00:05';

INSERT INTO FabricanteTemporal (idFabricante, nome)
VALUES (2, N'Butantan');

WAITFOR DELAY '00:00:05';

INSERT INTO FabricanteTemporal (idFabricante, nome)
VALUES (3, N'Fiocruz');

WAITFOR DELAY '00:00:05';

UPDATE FabricanteTemporal
SET nome = N'Pfizer Brasil'
WHERE idFabricante = 1;
GO


-- Definir o intervalo de consulta
DECLARE @Inicio DATETIME2;
DECLARE @Fim DATETIME2;

SET @Fim = SYSUTCDATETIME();
SET @Inicio = DATEADD(MINUTE, -10, @Fim);

-- Consultar os registros no intervalo
SELECT *
FROM FabricanteTemporal
FOR SYSTEM_TIME BETWEEN @Inicio AND @Fim
ORDER BY idFabricante, InicioVigencia;
GO