CREATE TABLE Alunos(
    IdAluno INT PRIMARY KEY,
    Nome NVARCHAR(100) NOT NULL,
    DataNascimento DATE
);

CREATE TABLE Notas(
    IdNota INT PRIMARY KEY,
    IdAluno INT,
    Disciplina NVARCHAR(100) NOT NULL,
    Nota INT NOT NULL
);

INSERT INTO Alunos (IdAluno, Nome, DataNascimento) VALUES 
(11111, 'leo', '2006-06-03'),
(22222, 'amanda', '2001-11-01'),
(33333, 'joao', '2005-06-22'),
(44444, 'nicolas', '2004-04-24'),
(55555, 'ana', '2001-04-12');

INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES 
(1, 11111, 'MAT', 10),
(2, 22222, 'MAT', 4),
(3, 33333, 'MAT', 9),
(4, 44444, 'MAT', 7),
(5, 55555, 'MAT', 5);


SELECT * FROM Notas;
SELECT * FROM Alunos;
SELECT * FROM Notas WHERE Nota >= 7;
SELECT AVG(Nota) AS Media FROM Notas;
SELECT a.Nome, AVG(n.Nota) AS Media
FROM Alunos a
JOIN Notas n ON a.IdAluno = n.IdAluno
GROUP BY a.Nome
HAVING AVG(n.Nota) > 7;
SELECT Nome FROM Alunos
WHERE IdAluno NOT IN (SELECT IdAluno FROM Notas);


