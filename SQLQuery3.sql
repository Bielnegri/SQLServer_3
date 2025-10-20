CREATE DATABASE Mecanica;
USE Mecanica;

CREATE TABLE Cliente(
	ID INT NOT NULL IDENTITY(3401, 15),
	Nome VARCHAR(100) NOT NULL,
	Logradouro VARCHAR(200) NOT NULL,
	Numero INT NOT NULL CHECK(Numero >= 0),
	CEP CHAR(8) NOT NULL CHECK(LEN(CEP) = 8),
	Complemento VARCHAR(255) NOT NULL,
	PRIMARY KEY(ID)
);

CREATE TABLE Telefone_Cliente(
	ID_Cliente INT NOT NULL,
	Telefone VARCHAR(11) NOT NULL CHECK(LEN(Telefone) >=10)
	PRIMARY KEY (ID_Cliente, Telefone),
	FOREIGN KEY (ID_Cliente) REFERENCES Cliente(ID)
);

CREATE TABLE Veiculo(
	Placa CHAR(7) NOT NULL CHECK(LEN(Placa) = 7),
	Marca VARCHAR(30) NOT NULL,
	Modelo VARCHAR(30) NOT NULL,
	Cor VARCHAR(15) NOT NULL,
	Ano_Fabricacao INT NOT NULL CHECK(Ano_Fabricacao >=1997),
	Ano_Modelo INT NOT NULL CHECK(Ano_Modelo >=1997),
	Data_Aquisicao DATE NOT NULL,
	ID_Cliente INT NOT NULL,
	PRIMARY KEY (Placa),
	FOREIGN KEY (ID_Cliente) REFERENCES Cliente(ID),
	CONSTRAINT CHK_Veiculo CHECK(
		Ano_Modelo = Ano_Fabricacao OR
		Ano_Modelo = Ano_Fabricacao + 1
	)
);

CREATE TABLE Categoria(
	ID INT NOT NULL IDENTITY(1,1),
	Categoria VARCHAR(10) NOT NULL,
	Valor_Hora DECIMAL(4,2) NOT NULL CHECK(Valor_Hora >= 0),
	PRIMARY KEY(ID),
	CONSTRAINT CHK_Categoria CHECK(
		UPPER(Categoria) = 'ESTAGIARIO' AND Valor_Hora >= 15.00 OR
		UPPER(Categoria) = 'NIVEL_1' AND Valor_Hora >= 25.00 OR
		UPPER(Categoria) = 'NIVEL_2' AND Valor_Hora >= 35.00 OR
		UPPER(Categoria) = 'NIVEL_3' AND Valor_Hora >= 50.00 
	)
);

CREATE TABLE Funcionario(
	ID INT NOT NULL IDENTITY(101, 1),
	Nome VARCHAR(100) NOT NULL,
	Logradouro VARCHAR(200) NOT NULL,
	Numero INT NOT NULL CHECK(Numero >= 0),
	Telefone CHAR(11) NOT NULL CHECK(LEN(Telefone) >=10),
	Categoria_Habilitacao VARCHAR(2) NOT NULL CHECK(
		UPPER(Categoria_Habilitacao) = 'A' OR
		UPPER(Categoria_Habilitacao) = 'B' OR
		UPPER(Categoria_Habilitacao) = 'C' OR
		UPPER(Categoria_Habilitacao) = 'D' OR
		UPPER(Categoria_Habilitacao) = 'E' 
	),
	ID_Categoria INT NOT NULL,
	PRIMARY KEY(ID),
	FOREIGN KEY(ID_Categoria) REFERENCES Categoria(ID)
);

CREATE TABLE Peca(
	ID INT NOT NULL IDENTITY(3411, 7),
	Nome VARCHAR(30) NOT NULL,
	Preco DECIMAL(4,2) NOT NULL CHECK(Preco >=0),
	Estoque INT NOT NULL CHECK(Estoque >=10),
	PRIMARY KEY(ID)
);

CREATE TABLE Reparo(
	Placa_Veiculo CHAR(7) NOT NULL,
	ID_Funcionario INT NOT NULL,
	ID_Peca INT NOT NULL,
	Data_Reparo DATE NOT NULL DEFAULT(GETDATE()),
	Custo_Total DECIMAL(4,2) NOT NULL CHECK(Custo_Total >= 0),
	Tempo INT NOT NULL CHECK(Tempo >= 0),
	PRIMARY KEY(Placa_Veiculo, ID_Funcionario, ID_Peca, Data_Reparo),
	FOREIGN KEY(Placa_Veiculo) REFERENCES Veiculo(Placa),
	FOREIGN KEY(ID_Funcionario) REFERENCES Funcionario(ID),
	FOREIGN KEY(ID_Peca) REFERENCES Peca(ID)
);
