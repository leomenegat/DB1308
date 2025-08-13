CREATE TABLE Motoristas(
    IdMotorista INT PRIMARY KEY,
    Nome NVARCHAR(100) NOT NULL,
    CNH NVARCHAR(20) NOT NULL
);

CREATE TABLE Viagens(
    IdViagem INT PRIMARY KEY,
    IdMotorista INT,
    Origem NVARCHAR(100) NOT NULL,
    Destino NVARCHAR(100) NOT NULL,
    Data DATE NOT NULL,
    DistanciaKm DECIMAL(10,2) NOT NULL
);

INSERT INTO Motoristas (IdMotorista, Nome, CNH) VALUES
(1, 'paulo', '1234567890'),
(2, 'lucas', '9876543210'),
(3, 'fernanda', '5554443332');

INSERT INTO Viagens (IdViagem, IdMotorista, Origem, Destino, Data, DistanciaKm) VALUES
(101, 1, 'São Paulo', 'Rio de Janeiro', '2025-01-10', 430.5),
(102, 1, 'Rio de Janeiro', 'Belo Horizonte', '2025-02-05', 440.0),
(103, 2, 'Curitiba', 'São Paulo', '2025-03-12', 408.3);


SELECT v.*
FROM Viagens v
JOIN Motoristas m ON v.IdMotorista = m.IdMotorista
WHERE m.Nome = 'paulo';
SELECT m.Nome, SUM(v.DistanciaKm) AS DistanciaTotal
FROM Motoristas m
JOIN Viagens v ON m.IdMotorista = v.IdMotorista
GROUP BY m.Nome;
SELECT *
FROM Viagens
WHERE DistanciaKm > 500;
SELECT Nome
FROM Motoristas
WHERE IdMotorista NOT IN (SELECT IdMotorista FROM Viagens);