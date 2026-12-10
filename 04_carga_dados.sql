USE VacinacaoDB;
GO

-- Inserir dados fictícios na tabela Pessoa
INSERT INTO Pessoa (nome, CPF, dataNascimento)
VALUES
(N'Ana Silva', '00000000001', '1990-03-15'),
(N'Bruno Santos', '00000000002', '1985-07-22'),
(N'Carla Oliveira', '00000000003', '1995-11-10'),
(N'Daniel Souza', '00000000004', '1988-01-25'),
(N'Elisa Costa', '00000000005', '1992-06-18'),
(N'Felipe Lima', '00000000006', '1980-09-12'),
(N'Gabriela Rocha', '00000000007', '1998-04-30'),
(N'Hugo Almeida', '00000000008', '1975-12-05'),
(N'Isabela Gomes', '00000000009', '2000-02-14'),
(N'João Ribeiro', '00000000010', '1993-08-20'),
(N'Larissa Martins', '00000000011', '1987-05-09'),
(N'Marcos Ferreira', '00000000012', '1982-10-17'),
(N'Natalia Barbosa', '00000000013', '1996-03-28'),
(N'Pedro Carvalho', '00000000014', '1991-07-08'),
(N'Renata Alves', '00000000015', '1989-11-23');
GO

-- Validar os dados inseridos
SELECT * FROM Pessoa;



-- Inserir dados fictícios na tabela Vacinador
INSERT INTO Vacinador (idPessoa, registroProfissional)
VALUES
(1, 'COREN-RJ-000001'),
(2, 'COREN-RJ-000002'),
(3, 'COREN-RJ-000003'),
(4, 'COREN-RJ-000004'),
(5, 'COREN-RJ-000005');
GO

-- Validar os dados inseridos
SELECT * FROM Vacinador;


-- Inserir dados na tabela Fabricante
INSERT INTO Fabricante (nome)
VALUES
(N'Pfizer'),
(N'Butantan'),
(N'Fiocruz'),
(N'Moderna'),
(N'Sanofi');
GO

-- Validar os dados inseridos
SELECT * FROM Fabricante;


-- Inserir dados na tabela Vacina
INSERT INTO Vacina (nome, tipo, idFabricante)
VALUES
(N'Comirnaty', N'COVID-19', 1),
(N'CoronaVac', N'COVID-19', 2),
(N'AstraZeneca', N'COVID-19', 3),
(N'Spikevax', N'COVID-19', 4),
(N'Hexaxim', N'Hexavalente', 5),
(N'Vacina experimental', N'Experimental', NULL);
GO

-- Validar os dados inseridos
SELECT * FROM Vacina;



-- Inserir dados na tabela Lote
INSERT INTO Lote (codigo, dataValidade, quantidade, idVacina)
VALUES
('LOT001', DATEADD(DAY, -10, GETDATE()), 50, 1),
('LOT002', DATEADD(DAY, 15, GETDATE()), 80, 2),
('LOT003', DATEADD(DAY, 90, GETDATE()), 60, 3),
('LOT004', DATEADD(DAY, -20, GETDATE()), 40, 4),
('LOT005', DATEADD(DAY, 25, GETDATE()), 100, 5),
('LOT006', DATEADD(DAY, 120, GETDATE()), 30, 6);
GO

-- Validar os dados inseridos
SELECT * FROM Lote;

-- Inserir dados na tabela Ampola
INSERT INTO Ampola (codigo, quantidadeDoses, dataDescarte, idLote)
VALUES
('AMP001', 10, GETDATE(), 1),
('AMP002', 10, GETDATE(), 2),
('AMP003', 10, GETDATE(), 3),
('AMP004', 10, GETDATE(), 4),
('AMP005', 10, GETDATE(), 5),
('AMP006', 10, NULL, 6),
('AMP007', 10, NULL, 1),
('AMP008', 10, NULL, 2),
('AMP009', 10, NULL, 3),
('AMP010', 10, NULL, 5);
GO

-- Validar os dados inseridos
SELECT * FROM Ampola;


-- Inserir dados na tabela Vacinacao
INSERT INTO Vacinacao
(dataVacinacao, idPessoa, idVacinador, idAmpola)
VALUES
-- Ampola 1: 10 doses utilizadas
(DATEADD(DAY, -5, GETDATE()), 1, 2, 1),
(DATEADD(DAY, -5, GETDATE()), 6, 2, 1),
(DATEADD(DAY, -5, GETDATE()), 7, 2, 1),
(DATEADD(DAY, -5, GETDATE()), 8, 2, 1),
(DATEADD(DAY, -5, GETDATE()), 9, 2, 1),
(DATEADD(DAY, -5, GETDATE()), 10, 2, 1),
(DATEADD(DAY, -5, GETDATE()), 11, 2, 1),
(DATEADD(DAY, -5, GETDATE()), 12, 2, 1),
(DATEADD(DAY, -5, GETDATE()), 13, 2, 1),
(DATEADD(DAY, -5, GETDATE()), 14, 2, 1),

-- Ampola 2: 5 doses utilizadas
(DATEADD(DAY, -4, GETDATE()), 1, 3, 2),
(DATEADD(DAY, -4, GETDATE()), 2, 3, 2),
(DATEADD(DAY, -4, GETDATE()), 6, 3, 2),
(DATEADD(DAY, -4, GETDATE()), 7, 3, 2),
(DATEADD(DAY, -4, GETDATE()), 8, 3, 2),

-- Ampola 3: 6 doses utilizadas
(DATEADD(DAY, -3, GETDATE()), 1, 4, 3),
(DATEADD(DAY, -3, GETDATE()), 3, 4, 3),
(DATEADD(DAY, -3, GETDATE()), 9, 4, 3),
(DATEADD(DAY, -3, GETDATE()), 10, 4, 3),
(DATEADD(DAY, -3, GETDATE()), 11, 4, 3),
(DATEADD(DAY, -3, GETDATE()), 12, 4, 3),

-- Ampola 4: 4 doses utilizadas
(DATEADD(DAY, -2, GETDATE()), 1, 5, 4),
(DATEADD(DAY, -2, GETDATE()), 4, 5, 4),
(DATEADD(DAY, -2, GETDATE()), 13, 5, 4),
(DATEADD(DAY, -2, GETDATE()), 14, 5, 4),

-- Ampola 5: 8 doses utilizadas
(DATEADD(DAY, -1, GETDATE()), 1, 2, 5),
(DATEADD(DAY, -1, GETDATE()), 5, 2, 5),
(DATEADD(DAY, -1, GETDATE()), 6, 2, 5),
(DATEADD(DAY, -1, GETDATE()), 7, 2, 5),
(DATEADD(DAY, -1, GETDATE()), 8, 2, 5),
(DATEADD(DAY, -1, GETDATE()), 9, 2, 5),
(DATEADD(DAY, -1, GETDATE()), 10, 2, 5),
(DATEADD(DAY, -1, GETDATE()), 15, 2, 5),

-- Demais ampolas
(GETDATE(), 6, 1, 6),
(GETDATE(), 7, 1, 6),
(GETDATE(), 8, 2, 7),
(GETDATE(), 9, 3, 8),
(GETDATE(), 10, 4, 9),
(GETDATE(), 11, 5, 10);
GO

-- Validar os dados inseridos
SELECT * FROM Vacinacao;

-- Validar a quantidade de registros
SELECT COUNT(*) AS TotalVacinacoes
FROM Vacinacao;


-- Verificar a quantidade de registros de cada tabela
SELECT 'Pessoa' AS Tabela, COUNT(*) AS Quantidade FROM Pessoa
UNION ALL
SELECT 'Vacinador', COUNT(*) FROM Vacinador
UNION ALL
SELECT 'Fabricante', COUNT(*) FROM Fabricante
UNION ALL
SELECT 'Vacina', COUNT(*) FROM Vacina
UNION ALL
SELECT 'Lote', COUNT(*) FROM Lote
UNION ALL
SELECT 'Ampola', COUNT(*) FROM Ampola
UNION ALL
SELECT 'Vacinacao', COUNT(*) FROM Vacinacao;