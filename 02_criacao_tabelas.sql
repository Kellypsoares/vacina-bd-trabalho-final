USE VacinacaoDB;
GO

CREATE TABLE Pessoa (
    idPessoa INT IDENTITY(1,1) PRIMARY KEY,
    nome NVARCHAR(150) NOT NULL,
    CPF VARCHAR(11) NOT NULL UNIQUE,
    dataNascimento DATE NOT NULL
);
GO



SELECT * FROM Pessoa;

-- Criar tabela Vacinador
CREATE TABLE Vacinador (
    idPessoa INT PRIMARY KEY,
    registroProfissional VARCHAR(50) NOT NULL UNIQUE,

    CONSTRAINT FK_Vacinador_Pessoa
        FOREIGN KEY (idPessoa)
        REFERENCES Pessoa(idPessoa)
);
GO

SELECT * FROM Vacinador;

-- Criar tabela Fabricante
CREATE TABLE Fabricante (
    idFabricante INT IDENTITY(1,1) PRIMARY KEY,
    nome NVARCHAR(150) NOT NULL
);
GO

SELECT * FROM Fabricante;

-- Criar tabela Vacina
CREATE TABLE Vacina (
    idVacina INT IDENTITY(1,1) PRIMARY KEY,
    nome NVARCHAR(150) NOT NULL,
    tipo NVARCHAR(100) NOT NULL,
    idFabricante INT NULL,

    CONSTRAINT FK_Vacina_Fabricante
        FOREIGN KEY (idFabricante)
        REFERENCES Fabricante(idFabricante)
);
GO

SELECT * FROM Vacina;

-- Criar tabela Lote
CREATE TABLE Lote (
    idLote INT IDENTITY(1,1) PRIMARY KEY,
    codigo VARCHAR(50) NOT NULL,
    dataValidade DATE NOT NULL,
    quantidade INT NOT NULL,
    idVacina INT NOT NULL,

    CONSTRAINT FK_Lote_Vacina
        FOREIGN KEY (idVacina)
        REFERENCES Vacina(idVacina),

    CONSTRAINT CK_Lote_Quantidade
        CHECK (quantidade BETWEEN 1 AND 100)
);
GO

SELECT * FROM Lote;

-- Criar tabela Ampola
CREATE TABLE Ampola (
    idAmpola INT IDENTITY(1,1) PRIMARY KEY,
    codigo VARCHAR(50) NOT NULL,
    quantidadeDoses INT NOT NULL,
    dataDescarte DATETIME2 NULL,
    idLote INT NOT NULL,

    CONSTRAINT FK_Ampola_Lote
        FOREIGN KEY (idLote)
        REFERENCES Lote(idLote)
);
GO

SELECT * FROM Ampola;

-- Criar tabela Vacinacao
CREATE TABLE Vacinacao (
    idVacinacao INT IDENTITY(1,1) PRIMARY KEY,
    dataVacinacao DATETIME2 NOT NULL,
    idPessoa INT NOT NULL,
    idVacinador INT NOT NULL,
    idAmpola INT NOT NULL,

    CONSTRAINT FK_Vacinacao_Pessoa
        FOREIGN KEY (idPessoa)
        REFERENCES Pessoa(idPessoa),

    CONSTRAINT FK_Vacinacao_Vacinador
        FOREIGN KEY (idVacinador)
        REFERENCES Vacinador(idPessoa),

    CONSTRAINT FK_Vacinacao_Ampola
        FOREIGN KEY (idAmpola)
        REFERENCES Ampola(idAmpola)
);
GO

SELECT * FROM Vacinacao;