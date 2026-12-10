USE VacinacaoDB;
GO

-- Declarar as variáveis do cursor
DECLARE @Data DATETIME2;
DECLARE @Paciente NVARCHAR(150);
DECLARE @Lote VARCHAR(50);
DECLARE @Fabricante NVARCHAR(150);

-- Declarar o cursor
DECLARE cursor_vacinacoes CURSOR FOR
SELECT
    vc.dataVacinacao,
    p.nome,
    l.codigo,
    f.nome
FROM Vacinacao vc
INNER JOIN Pessoa p ON vc.idPessoa = p.idPessoa
INNER JOIN Ampola a ON vc.idAmpola = a.idAmpola
INNER JOIN Lote l ON a.idLote = l.idLote
INNER JOIN Vacina v ON l.idVacina = v.idVacina
LEFT JOIN Fabricante f ON v.idFabricante = f.idFabricante
ORDER BY vc.dataVacinacao;

-- Abrir o cursor
OPEN cursor_vacinacoes;

-- Buscar o primeiro registro
FETCH NEXT FROM cursor_vacinacoes
INTO @Data, @Paciente, @Lote, @Fabricante;

-- Percorrer os registros
WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT CONCAT(
        'Data: ', CONVERT(VARCHAR(19), @Data, 120),
        ' | Paciente: ', @Paciente,
        ' | Lote: ', @Lote,
        ' | Fabricante: ', COALESCE(@Fabricante, 'Nao informado')
    );

    FETCH NEXT FROM cursor_vacinacoes
    INTO @Data, @Paciente, @Lote, @Fabricante;
END;

-- Fechar e liberar o cursor
CLOSE cursor_vacinacoes;
DEALLOCATE cursor_vacinacoes;
GO