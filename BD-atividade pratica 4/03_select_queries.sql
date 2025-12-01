SELECT e.nome AS Evento, a.nome AS Artista, l.nome AS Local
FROM Evento e
JOIN Artista a ON a.idArtista = e.idArtista
JOIN LocalEvento l ON l.idLocal = e.idLocal;

SELECT nome, email
FROM Cliente
ORDER BY nome ASC;

SELECT *
FROM Ingresso
WHERE preco > 300
ORDER BY preco DESC;

SELECT v.idVenda, c.nome, v.dataVenda, v.valorTotal
FROM Venda v
JOIN Cliente c ON c.idCliente = v.idCliente;

SELECT nome, dataEvento
FROM Evento
WHERE dataEvento > CURRENT_DATE()
ORDER BY dataEvento
LIMIT 2;
