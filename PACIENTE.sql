CREATE TABLE Pacientes(
    IdPaciente INT PRIMARY KEY,
    Nome NVARCHAR(100) NOT NULL,
    DataNascimento DATE NOT NULL
);

CREATE TABLE Consultas(
    IdConsulta INT PRIMARY KEY,
    IdPaciente INT,
    DataConsulta DATE NOT NULL,
    Medico NVARCHAR(100) NOT NULL
);

INSERT INTO Pacientes (IdPaciente, Nome, DataNascimento) VALUES
(1, 'carlos', '1980-05-12'),
(2, 'maria', '1995-10-30'),
(3, 'joao', '1975-02-20'),
(4, 'ana', '2000-08-15');

INSERT INTO Consultas (IdConsulta, IdPaciente, DataConsulta, Medico) VALUES
(101, 1, '2025-01-15', 'Dr. jose'),
(102, 2, '2025-01-16', 'Dra. paula'),
(103, 1, '2025-02-01', 'Dr. jose'),
(104, 3, '2025-02-10', 'Dr. marcos');


SELECT p.Nome, c.Medico, c.DataConsulta
FROM Pacientes p
JOIN Consultas c ON p.IdPaciente = c.IdPaciente
WHERE c.Medico = 'Dr. jose';
SELECT DataConsulta, COUNT(*) AS TotalConsultas
FROM Consultas
GROUP BY DataConsulta;
SELECT Nome
FROM Pacientes
WHERE IdPaciente NOT IN (SELECT IdPaciente FROM Consultas);
SELECT TOP 1 Nome, DataNascimento
FROM Pacientes
ORDER BY DataNascimento ASC;