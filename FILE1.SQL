CREATE DATABASE LibreriaInternacional;
USE LibreriaInternacional;


-- ------ TABLA LIBROS ------ --
CREATE TABLE Libros(
	ID_Libro INT PRIMARY KEY AUTO_INCREMENT,
    Titulo VARCHAR(30) NOT NULL, 
    Year_Publicacion DATE NOT NULL
);
INSERT INTO Libros (Titulo, Year_Publicacion) VALUES
('Cien años de soledad', '1967-05-30'),
('Don Quijote de la Mancha', '1605-01-16'),
('La sombra del viento', '2001-04-12'),
('El principito', '1943-04-06'),
('1984', '1949-06-08'),
('El código Da Vinci', '2003-03-18'),
('Harry Potter y la piedra', '1997-06-26');


-- ------ TABLA CATEGORIAS ------ --
CREATE TABLE Categorias(
	ID_Categoria INT PRIMARY KEY AUTO_INCREMENT, 
    Nombre VARCHAR(20) NOT NULL
);
CREATE TABLE Libros_Categorias(
	ID_LC INT PRIMARY KEY AUTO_INCREMENT,
    ID_Categoria INT NOT NULL,
    ID_Libro INT NOT NULL,
    
    FOREIGN KEY (ID_Categoria) REFERENCES Categorias(ID_Categoria),
    FOREIGN KEY (ID_Libro) REFERENCES Libros(ID_Libro)
);
INSERT INTO Categorias (Nombre) VALUES
('Novela'),
('Ciencia Ficcion'),
('Fantasia'),
('Romance'),
('Misterio'),
('Terror'),
('Suspenso'),
('Aventura'),
('Drama'),
('Historia');
INSERT INTO Libros_Categorias (ID_Categoria, ID_Libro) VALUES
(1, 1), -- Cien años de soledad -> Novela
(1, 2), -- Don Quijote -> Novela
(5, 3), -- La sombra del viento -> Misterio
(3, 4), -- El principito -> Fantasia
(2, 5), -- 1984 -> Ciencia Ficcion
(5, 6), -- El código Da Vinci -> Misterio
(3, 7); -- Harry Potter -> Fantasia

-- ------ TABLA AUTORES ------ --
CREATE TABLE Autores(
	ID_Autor INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(50) NOT NULL,
    Nacionalidad VARCHAR(40) NOT NULL
);
CREATE TABLE Autor_Libro(
	ID_AL INT PRIMARY KEY AUTO_INCREMENT,
    ID_Autor INT NOT NULL,
    ID_Libro INT NOT NULL,
    
    FOREIGN KEY (ID_Autor) REFERENCES Autores(ID_Autor),
    FOREIGN KEY (ID_Libro) REFERENCES Libros(ID_Libro)
);
INSERT INTO Autores (Nombre, Nacionalidad) VALUES
('Gabriel Garcia Marquez', 'Colombiano'),
('Miguel de Cervantes', 'Español'),
('Carlos Ruiz Zafon', 'Español'),
('Antoine de Saint-Exupery', 'Frances'),
('George Orwell', 'Britanico'),
('Dan Brown', 'Estadounidense'),
('J.K. Rowling', 'Britanica');
INSERT INTO Autor_Libro (ID_Autor, ID_Libro) VALUES
(1, 1), -- Cien años de soledad -> Gabriel Garcia Marquez
(2, 2), -- Don Quijote -> Miguel de Cervantes
(3, 3), -- La sombra del viento -> Carlos Ruiz Zafon
(4, 4), -- El principito -> Antoine de Saint-Exupery
(5, 5), -- 1984 -> George Orwell
(6, 6), -- El codigo Da Vinci -> Dan Brown
(7, 7); -- Harry Potter -> J.K. Rowling


-- ------ TABLA EDITORIALES ------ --
CREATE TABLE Editoriales(
	ID_Editorial INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(30) NOT NULL,
    Pais VARCHAR(40) NOT NULL
);
CREATE TABLE Edit_Libro(
	ID_EL INT PRIMARY KEY AUTO_INCREMENT,
    ID_Editorial INT NOT NULL,
    ID_Libro INT NOT  NULL,
    
    FOREIGN KEY (ID_Editorial) REFERENCES Editoriales(ID_Editorial),
    FOREIGN KEY (ID_Libro) REFERENCES Libros(ID_Libro)
);
INSERT INTO Editoriales (Nombre, Pais) VALUES
('Sudamericana', 'Argentina'),
('Francisco de Robles', 'España'),
('Planeta', 'España'),
('Reynal & Hitchcock', 'Estados Unidos'),
('Secker & Warburg', 'Reino Unido'),
('Doubleday', 'Estados Unidos'),
('Bloomsbury', 'Reino Unido');
INSERT INTO Edit_Libro (ID_Editorial, ID_Libro) VALUES
(1, 1), -- Cien años de soledad -> Sudamericana
(2, 2), -- Don Quijote -> Francisco de Robles
(3, 3), -- La sombra del viento -> Planeta
(4, 4), -- El principito -> Reynal & Hitchcock
(5, 5), -- 1984 -> Secker & Warburg
(6, 6), -- El codigo Da Vinci -> Doubleday
(7, 7); -- Harry Potter -> Bloomsbury


-- ------ TABLA USUARIOS ------ --
CREATE TABLE Usuarios(
	ID_Usuario INT PRIMARY KEY AUTO_INCREMENT,
    Nombre VARCHAR(30) NOT NULL,
    Correo VARCHAR(100) UNIQUE NOT NULL,
    Fecha_Registro DATETIME NOT NULL
);
INSERT INTO Usuarios (Nombre, Correo, Fecha_Registro) VALUES
('Ana Lopez', 'ana.lopez@gmail.com', '2023-05-12 10:00:00'),
('Carlos Perez', 'carlos.perez@yahoo.com', '2023-11-03 11:30:00'),
('Maria Gonzalez', 'maria.gonzalez@hotmail.com', '2024-04-18 09:15:00'),
('Jose Ramirez', 'jose.ramirez@gmail.com', '2024-12-22 14:45:00'),
('Laura Fernandez', 'laura.fernandez@outlook.com', '2025-07-09 16:20:00'),
('Diego Morales', 'diego.morales@gmail.com', '2025-11-27 13:10:00'),
('Sofia Vargas', 'sofia.vargas@yahoo.com', '2026-04-23 08:55:00');

-- ------ TABLA PRESTAMOS ------ --
CREATE TABLE Prestamos(
	ID_Prestamo INT PRIMARY KEY AUTO_INCREMENT,
    ID_Usuario INT NOT NULL,
    Fecha_Prestamo DATETIME,
    
    FOREIGN KEY (ID_Usuario) REFERENCES Usuarios(ID_Usuario)
);
CREATE TABLE Detalle_Prestamos(
	ID_DP INT PRIMARY KEY AUTO_INCREMENT,
    ID_Prestamo INT NOT NULL,
    ID_Libro INT NOT NULL,
    Fecha_Devolucion DATETIME,
    
    FOREIGN KEY (ID_Prestamo) REFERENCES Prestamos(ID_Prestamo),
    FOREIGN KEY (ID_Libro) REFERENCES Libros(ID_Libro)
);
INSERT INTO Prestamos (ID_Prestamo, ID_Usuario, Fecha_Prestamo) VALUES
(1, 1, '2023-06-01 09:00:00'),
(2, 1, '2023-07-10 10:00:00'),
(3, 2, '2023-12-05 11:00:00'),
(4, 3, '2024-05-10 14:00:00'),
(5, 3, '2024-06-15 15:30:00'),
(6, 4, '2025-01-15 16:00:00'),
(7, 5, '2025-08-10 13:00:00'),
(8, 6, '2025-12-15 12:00:00'),
(9, 1, '2024-01-20 09:30:00'),
(10, 7, '2026-04-23 10:00:00');
INSERT INTO Detalle_Prestamos (ID_DP, ID_Prestamo, ID_Libro, Fecha_Devolucion) VALUES
-- Ana
(1, 1, 1, '2023-06-10 10:00:00'),
(2, 2, 1, '2023-07-20 10:00:00'), 
(3, 9, 2, NULL), 
-- Carlos
(4, 3, 3, '2023-12-20 12:00:00'),
-- Maria
(5, 4, 4, NULL),
(6, 5, 1, '2024-06-25 15:00:00'),
-- Jose
(7, 6, 5, NULL),
-- Laura
(8, 7, 2, '2025-08-20 13:00:00'),
-- Diego
(9, 8, 3, NULL),
-- Sofia (reciente)
(10, 10, 4, NULL);




-- ------ CONSULTAS ------ --

-- ------------------------------- NIVEL 1 -------------------------------------
SELECT * FROM Libros;
--
SELECT Titulo, Year_Publicacion FROM Libros;
--
SELECT * FROM Usuarios ORDER BY Fecha_Registro DESC LIMIT 3;

-- ------------------------------- NIVEL 2 -------------------------------------
SELECT 
    Libros.ID_Libro,
    Libros.Titulo,
    Libros.Year_Publicacion AS Año_Publicado,
    Autores.Nombre AS Autor
FROM Libros
INNER JOIN Autor_Libro
    ON Autor_Libro.ID_Libro = Libros.ID_Libro
INNER JOIN Autores 
    ON Autores.ID_Autor = Autor_Libro.ID_Autor;

-- ---------------------------------------------
SELECT 
    Libros.ID_Libro,
    Libros.Titulo,
    Libros.Year_Publicacion AS Año_Publicado,
    Editoriales.Nombre AS Editorial
FROM Libros
INNER JOIN Edit_Libro
	ON Edit_Libro.ID_Libro = Libros.ID_Libro
INNER JOIN Editoriales
	ON Editoriales.ID_Editorial = Edit_Libro.ID_Editorial;
-- ----------------------------------------------
SELECT 
    Libros.ID_Libro,
    Libros.Titulo,
    Libros.Year_Publicacion AS Año_Publicado,
    Categorias.Nombre AS Categoria
FROM Libros
INNER JOIN Libros_Categorias
	ON Libros_Categorias.ID_Libro = Libros.ID_Libro
INNER JOIN Categorias
	ON Categorias.ID_Categoria = Libros_Categorias.ID_Categoria;



-- ------------------------------- NIVEL 3 -------------------------------------
SELECT
    Prestamos.ID_Prestamo,
    Usuarios.Nombre AS Usuario,
    Libros.Titulo AS Libro,
    Prestamos.Fecha_Prestamo
FROM Prestamos
INNER JOIN Usuarios 
    ON Prestamos.ID_Usuario = Usuarios.ID_Usuario
INNER JOIN Detalle_Prestamos 
    ON Prestamos.ID_Prestamo = Detalle_Prestamos.ID_Prestamo
INNER JOIN Libros 
    ON Detalle_Prestamos.ID_Libro = Libros.ID_Libro;

-- -----------------------------------------------------
SELECT
    Prestamos.ID_Prestamo,
    Usuarios.Nombre AS Usuario,
    Libros.Titulo AS Libro,
    Prestamos.Fecha_Prestamo,
    Detalle_Prestamos.Fecha_Devolucion
FROM Prestamos
INNER JOIN Usuarios 
    ON Prestamos.ID_Usuario = Usuarios.ID_Usuario
INNER JOIN Detalle_Prestamos 
    ON Prestamos.ID_Prestamo = Detalle_Prestamos.ID_Prestamo
INNER JOIN Libros 
    ON Detalle_Prestamos.ID_Libro = Libros.ID_Libro WHERE Detalle_Prestamos.Fecha_Devolucion IS NULL;

-- --------------------------------------------------------
SELECT
	Prestamos.ID_Prestamo,
    Usuarios.Nombre AS Comprantes,
    Libros.Titulo AS Libro,
    Prestamos.Fecha_Prestamo
FROM Prestamos
INNER JOIN Usuarios
	ON Prestamos.ID_Usuario = Usuarios.ID_Usuario
INNER JOIN Detalle_Prestamos
	ON Detalle_Prestamos.ID_Prestamo = Prestamos.ID_Prestamo
INNER JOIN Libros
	ON Detalle_Prestamos.ID_Libro = Libros.ID_Libro;
    
    
-- ------------------------------- NIVEL 4 -------------------------------------
SELECT
    Categorias.Nombre AS Categoria,
    COUNT(Libros.ID_Libro) AS Cantidad
FROM Categorias
INNER JOIN Libros_Categorias 
    ON Categorias.ID_Categoria = Libros_Categorias.ID_Categoria
INNER JOIN Libros 
    ON Libros_Categorias.ID_Libro = Libros.ID_Libro
GROUP BY Categorias.Nombre;

-- -------------------------------------------------------
SELECT
    Usuarios.Nombre AS Usuario,
    COUNT(Prestamos.ID_Prestamo) AS NUM_PRESTAMOS
FROM Usuarios
INNER JOIN Prestamos 
    ON Usuarios.ID_Usuario = Prestamos.ID_Usuario
GROUP BY Usuarios.Nombre;
-- --------------------------------------------------------
SELECT
    Editoriales.Nombre AS Editorial,
    COUNT(Libros.ID_Libro) AS Cantidad
FROM Editoriales
INNER JOIN Edit_Libro
	ON Edit_Libro.ID_Editorial = Editoriales.ID_Editorial
INNER JOIN Libros 
    ON Libros.ID_Libro = Edit_Libro.ID_Libro
GROUP BY Editoriales.Nombre;


-- ------------------------------- NIVEL 5 -------------------------------------

SELECT 
	Usuarios.Nombre AS Usuario,
    count(Prestamos.ID_Prestamo) AS Num_Prestamos
FROM Usuarios
INNER JOIN Prestamos
	ON Prestamos.ID_Usuario = Usuarios.ID_Usuario
GROUP BY Usuarios.Nombre
ORDER BY COUNT(Prestamos.ID_Prestamo) DESC
LIMIT 1;

-- --------------------------------------------------------
SELECT
    Libros.Titulo AS Libro,
    COUNT(Detalle_Prestamos.ID_Libro) AS Veces_Prestado
FROM Libros
INNER JOIN Detalle_Prestamos 
    ON Libros.ID_Libro = Detalle_Prestamos.ID_Libro
GROUP BY Libros.Titulo
ORDER BY COUNT(Detalle_Prestamos.ID_DP) DESC
LIMIT 1;

-- --------------------------------------------------------
SELECT
    Categorias.Nombre AS Categoria,
    COUNT(Detalle_Prestamos.ID_Libro) AS Num_Libro
FROM Categorias
INNER JOIN Libros_Categorias 
    ON Categorias.ID_Categoria = Libros_Categorias.ID_Categoria
INNER JOIN Detalle_Prestamos 
    ON Libros_Categorias.ID_Libro = Detalle_Prestamos.ID_Libro
GROUP BY Categorias.Nombre
ORDER BY COUNT(Detalle_Prestamos.ID_Libro) DESC
LIMIT 1;
