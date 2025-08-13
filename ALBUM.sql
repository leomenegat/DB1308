CREATE TABLE Albuns(
    IdAlbum INT PRIMARY KEY,
    Nome NVARCHAR(100) NOT NULL,
    Artista NVARCHAR(100) NOT NULL,
    AnoLancamento INT NOT NULL
);

CREATE TABLE Musicas(
    IdMusica INT PRIMARY KEY,
    IdAlbum INT,
    Titulo NVARCHAR(100) NOT NULL,
    DuracaoSegundos INT NOT NULL
);

INSERT INTO Albuns (IdAlbum, Nome, Artista, AnoLancamento) VALUES
(1, 'Fine Line', 'Harry S', 2019),
(2, 'HS', 'Harry S', 2017),
(3, 'Harrys house', 'Harry S', 2022);

INSERT INTO Musicas (IdMusica, IdAlbum, Titulo, DuracaoSegundos) VALUES
(101, 1, 'Amanhecer', 240),
(102, 1, 'Liberdade', 310),
(103, 2, 'Caminho Certo', 200),
(104, 3, 'Sonho Bom', 400),
(105, 3, 'Noite Serena', 360);


SELECT Titulo
FROM Musicas
WHERE IdAlbum = 1;
SELECT a.Artista, COUNT(m.IdMusica) AS TotalMusicas
FROM Albuns a
JOIN Musicas m ON a.IdAlbum = m.IdAlbum
GROUP BY a.Artista;
SELECT TOP 1 a.Nome, SUM(m.DuracaoSegundos) AS DuracaoTotal
FROM Albuns a
JOIN Musicas m ON a.IdAlbum = m.IdAlbum
GROUP BY a.Nome
ORDER BY DuracaoTotal DESC;
SELECT Titulo, DuracaoSegundos
FROM Musicas
WHERE DuracaoSegundos > 300;

