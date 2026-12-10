USE VacinacaoDB;
GO

-- Lotes que vencerão nos próximos 30 dias
SELECT
    idLote,
    codigo,
    dataValidade,
    quantidade,
    'A vencer' AS Situacao
FROM Lote
WHERE dataValidade >= CAST(GETDATE() AS DATE)
AND dataValidade <= DATEADD(DAY, 30, CAST(GETDATE() AS DATE))

UNION

-- Lotes vencidos nos últimos 30 dias
SELECT
    idLote,
    codigo,
    dataValidade,
    quantidade,
    'Vencido' AS Situacao
FROM Lote
WHERE dataValidade >= DATEADD(DAY, -30, CAST(GETDATE() AS DATE))
AND dataValidade < CAST(GETDATE() AS DATE)

ORDER BY dataValidade;