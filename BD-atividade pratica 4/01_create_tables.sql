CREATE TABLE Artista (
    idArtista INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    genero VARCHAR(50),
    nacionalidade VARCHAR(50)
);

CREATE TABLE LocalEvento (
    idLocal INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(150) NOT NULL,
    capacidade INT NOT NULL
);

CREATE TABLE Evento (
    idEvento INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(120) NOT NULL,
    dataEvento DATE NOT NULL,
    idArtista INT NOT NULL,
    idLocal INT NOT NULL,
    FOREIGN KEY (idArtista) REFERENCES Artista(idArtista),
    FOREIGN KEY (idLocal) REFERENCES LocalEvento(idLocal)
);

CREATE TABLE Cliente (
    idCliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE Ingresso (
    idIngresso INT PRIMARY KEY AUTO_INCREMENT,
    idEvento INT NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (idEvento) REFERENCES Evento(idEvento)
);

CREATE TABLE Venda (
    idVenda INT PRIMARY KEY AUTO_INCREMENT,
    idCliente INT NOT NULL,
    dataVenda DATE NOT NULL,
    valorTotal DECIMAL(10,2),
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

CREATE TABLE ItemVenda (
    idVenda INT NOT NULL,
    idIngresso INT NOT NULL,
    quantidade INT NOT NULL,
    PRIMARY KEY (idVenda, idIngresso),
    FOREIGN KEY (idVenda) REFERENCES Venda(idVenda),
    FOREIGN KEY (idIngresso) REFERENCES Ingresso(idIngresso)
);
