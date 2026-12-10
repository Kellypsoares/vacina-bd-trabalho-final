USE VacinacaoDB;
GO

-- Criar procedure para identificar vacinações vencidas
CREATE PROCEDURE sp_PacientesVacinasVencidas
AS
BEGIN
    SELECT
        p.nome AS Paciente,
        f.nome AS Fabricante,
        l.codigo AS CodigoLote,
        vc.dataVacinacao,
        l.dataValidade
    FROM Vacinacao vc
    INNER JOIN Pessoa p ON vc.idPessoa = p.idPessoa
    INNER JOIN Ampola a ON vc.idAmpola = a.idAmpola
    INNER JOIN Lote l ON a.idLote = l.idLote
    INNER JOIN Vacina v ON l.idVacina = v.idVacina
    LEFT JOIN Fabricante f ON v.idFabricante = f.idFabricante
    WHERE CAST(vc.dataVacinacao AS DATE) > l.dataValidade;
END;
GO

-- Executar a procedure
EXEC sp_PacientesVacinasVencidas;