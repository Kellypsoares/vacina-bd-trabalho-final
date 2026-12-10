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