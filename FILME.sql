CREATE TABLE Filmes(
    IdFilme INT PRIMARY KEY,
    Titulo NVARCHAR(100) NOT NULL,
    Genero NVARCHAR(100) NOT NULL,
    Ano INT NOT NULL
);

CREATE TABLE Sessoes(
    IdSessao INT PRIMARY KEY,
    IdFilme INT,
    DataDia DATE,
    Hora TIME
);

INSERT INTO Filmes (IdFilme, Titulo, Genero, Ano) VALUES 
(111, 'Monica', 'animação', 2015),
(222, 'A Mumia', 'terror', 1987),
(333, 'Titanic', 'drama', 1999),
(444, 'Wicked', 'fantasia', 2024),
(555, 'Joao e maria', 'terror', 2016);

INSERT INTO Sessoes (IdSessao, IdFilme, DataDia, Hora) VALUES 
(1111, 111, '2025-08-22', '20:00'),
(2222, 222, '2025-08-22', '19:00'),
(3333, 333, '2025-08-22', '19:00'),
(4444, 444, '2025-08-22', '20:00'),
(5555, 555, '2025-08-22', '20:00');


SELECT * FROM Filmes WHERE Genero = 'terror';
SELECT s.*
FROM Sessoes s
JOIN Filmes f ON s.IdFilme = f.IdFilme
WHERE f.Ano > 2020;
SELECT f.Titulo, COUNT(s.IdSessao) AS TotalSessoes
FROM Filmes f
JOIN Sessoes s ON f.IdFilme = s.IdFilme
GROUP BY f.Titulo;
SELECT f.Titulo, s.DataDia
FROM Filmes f
JOIN Sessoes s ON f.IdFilme = s.IdFilme;

