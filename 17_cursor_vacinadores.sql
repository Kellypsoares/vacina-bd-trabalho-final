USE VacinacaoDB;
GO

-- Declarar as variáveis do cursor
DECLARE @Vacinador NVARCHAR(150);
DECLARE @TipoVacina NVARCHAR(100);
DECLARE @Fabricante NVARCHAR(150);
DECLARE @Validade DATE;

-- Declarar o cursor
DECLARE cursor_vacinadores CURSOR FOR
SELECT
    p.nome,
    v.tipo,
    f.nome,
    l.dataValidade
FROM Vacinador vd
INNER JOIN Pessoa p ON vd.idPessoa = p.idPessoa
INNER JOIN Vacinacao vc ON p.idPessoa = vc.idPessoa
INNER JOIN Ampola a ON vc.idAmpola = a.idAmpola
INNER JOIN Lote l ON a.idLote = l.idLote
INNER JOIN Vacina v ON l.idVacina = v.idVacina
LEFT JOIN Fabricante f ON v.idFabricante = f.idFabricante
ORDER BY p.nome;

-- Abrir o cursor
OPEN cursor_vacinadores;

FETCH NEXT FROM cursor_vacinadores
INTO @Vacinador, @TipoVacina, @Fabricante, @Validade;

-- Percorrer os registros
WHILE @@FETCH_STATUS = 0
BEGIN
    PRINT CONCAT(
        'Vacinador: ', @Vacinador,
        ' | Tipo: ', @TipoVacina,
        ' | Fabricante: ', COALESCE(@Fabricante, 'Nao informado'),
        ' | Validade: ', CONVERT(VARCHAR(10), @Validade, 103)
    );

    FETCH NEXT FROM cursor_vacinadores
    INTO @Vacinador, @TipoVacina, @Fabricante, @Validade;
END;

-- Fechar e liberar o cursor
CLOSE cursor_vacinadores;
DEALLOCATE cursor_vacinadores;
GO