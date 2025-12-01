INSERT INTO LocalEvento (nome, endereco, capacidade) VALUES
('Allianz Parque', 'Av. Francisco Matarazzo, 1705 - SP', 50000),
('Jeunesse Arena', 'Av. Embaixador Abelardo Bueno, RJ', 18000),
('Arena Fonte Nova', 'Ladeira da Fonte das Pedras, BA', 40000);

INSERT INTO Evento (nome, dataEvento, idArtista, idLocal) VALUES
('Ludmilla In The House', '2025-08-12', 1, 1),
('After Hours Tour', '2025-09-20', 2, 2),
('Billie Eilish World Tour', '2025-11-02', 3, 3);

INSERT INTO Cliente (nome, email, telefone) VALUES
('Rafael Silva', 'rafael@gmail.com', '11988887777'),
('Ana Beatriz', 'ana@gmail.com', '21999998888'),
('Carlos Mendes', 'carlos@gmail.com', '11933335555');

INSERT INTO Ingresso (idEvento, tipo, preco) VALUES
(1, 'Pista', 250.00),
(1, 'Camarote', 600.00),
(2, 'Pista Premium', 700.00),
(3, 'Arquibancada', 300.00);

INSERT INTO Venda (idCliente, dataVenda, valorTotal) VALUES
(1, '2025-02-01', 850.00),
(2, '2025-02-03', 700.00),
(3, '2025-02-04', 300.00);

INSERT INTO ItemVenda (idVenda, idIngresso, quantidade) VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 1),
(3, 4, 1);
