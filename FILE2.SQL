USE LibreriaInternacional;

-- ------------- CODIGO ADICIONAL -------------- --


-- ------------- NIVEL 1 -------------- --
SELECT AVG(Year_Publicacion) AS Promedio_Publicacion
FROM Libros;

-- -------------------------
SELECT COUNT(*) AS Total_Libros
FROM Libros;

-- -------------------------
SELECT COUNT(*) AS Total_Prestamos
FROM Prestamos;

-- -------------------------
SELECT 
    Usuarios.Nombre,
    COUNT(Prestamos.ID_Prestamo) AS Total_Prestamos
FROM Usuarios
LEFT JOIN Prestamos 
    ON Usuarios.ID_Usuario = Prestamos.ID_Usuario
GROUP BY Usuarios.Nombre;

-- -------------------------
SELECT 
    Libros.Titulo,
    COUNT(Detalle_Prestamos.ID_Prestamo) AS Veces_Prestado
FROM Libros
LEFT JOIN Detalle_Prestamos 
    ON Detalle_Prestamos.ID_Libro = Libros.ID_Libro
LEFT JOIN Prestamos 
    ON Prestamos.ID_Prestamo = Detalle_Prestamos.ID_Prestamo
GROUP BY Libros.Titulo;

-- -------------------------
SELECT 
    Categorias.Nombre,
    COUNT(Libros_Categorias.ID_Libro) AS Total_Libros
FROM Categorias
LEFT JOIN Libros_Categorias 
    ON Categorias.ID_Categoria = Libros_Categorias.ID_Categoria
GROUP BY Categorias.Nombre;

-- -------------------------
SELECT 
    Editoriales.Nombre,
    COUNT(Libros.ID_Libro) AS Total_Libros
FROM Editoriales
LEFT JOIN Edit_Libro
	ON Edit_Libro.ID_Editorial = Editoriales.ID_Editorial   
LEFT JOIN Libros 
    ON Libros.ID_Libro = Edit_Libro.ID_Libro
GROUP BY Editoriales.Nombre;



-- ------------- NIVEL 2 -------------- --

SELECT 
    Usuarios.Nombre,
    Prestamos.ID_Prestamo
FROM Usuarios
LEFT JOIN Prestamos 
    ON Usuarios.ID_Usuario = Prestamos.ID_Usuario;
    
-- -------------------------
SELECT 
    Libros.Titulo,
    Prestamos.ID_Prestamo
FROM Libros
LEFT JOIN Detalle_Prestamos
	ON Detalle_Prestamos.ID_Libro = Libros.ID_Libro
LEFT JOIN Prestamos 
    ON Prestamos.ID_Prestamo = Detalle_Prestamos.ID_Prestamo;
    
-- -------------------------
SELECT 
    Usuarios.Nombre,
    Prestamos.ID_Prestamo
FROM Usuarios
RIGHT JOIN Prestamos 
    ON Usuarios.ID_Usuario = Prestamos.ID_Usuario;
    
-- -------------------------
SELECT 
    Categorias.Nombre,
    Libros.Titulo
FROM Categorias
LEFT JOIN Libros_Categorias 
    ON Categorias.ID_Categoria = Libros_Categorias.ID_Categoria
LEFT JOIN Libros 
    ON Libros_Categorias.ID_Libro = Libros.ID_Libro;
    
-- -------------------------
SELECT 
    Usuarios.Nombre,
    Libros.Titulo
FROM Usuarios
LEFT JOIN Prestamos 
    ON Usuarios.ID_Usuario = Prestamos.ID_Usuario
LEFT JOIN Detalle_Prestamos
	ON Detalle_Prestamos.ID_Prestamo = Prestamos.ID_Prestamo
LEFT JOIN Libros 
    ON Libros.ID_Libro = Detalle_Prestamos.ID_Libro;
    


-- ------------- NIVEL 3 -------------- --

CREATE TABLE Multa (
    ID_Multa INT PRIMARY KEY AUTO_INCREMENT,
    ID_Prestamo INT NOT NULL,
    Monto DECIMAL(10,2),
    Fecha_Multa DATE,
    FOREIGN KEY (ID_Prestamo) REFERENCES Prestamos(ID_Prestamo)
);
INSERT INTO Multa (ID_Prestamo, Monto, Fecha_Multa) VALUES
(1, 1500.00, '2026-01-10'),
(2, 800.00, '2026-01-12'),
(3, 1200.00, '2026-01-15'),
(4, 500.00, '2026-01-18'),
(5, 2000.00, '2026-01-20'),
(2, 700.00, '2026-01-22'), 
(6, 950.00, '2026-01-25'),
(7, 400.00, '2026-01-28'),
(8, 1100.00, '2026-02-01'),
(9, 600.00, '2026-02-03'),
(10, 1300.00, '2026-02-05');


-- ------------- NIVEL 4 -------------- --

SELECT 
    Prestamos.ID_Prestamo,
    Multa.Monto
FROM Prestamos
INNER JOIN Multa 
    ON Prestamos.ID_Prestamo = Multa.ID_Prestamo;
    
-- -------------------------
SELECT 
    Usuarios.Nombre,
    SUM(Multa.Monto) AS Total_Multas
FROM Usuarios
INNER JOIN Prestamos 
    ON Usuarios.ID_Usuario = Prestamos.ID_Usuario
INNER JOIN Multa 
    ON Prestamos.ID_Prestamo = Multa.ID_Prestamo
GROUP BY Usuarios.Nombre;
-- -------------------------
-- -------------------------
-- -------------------------
-- -------------------------
