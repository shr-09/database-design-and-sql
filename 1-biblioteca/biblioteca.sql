DROP TABLE Prestamo CASCADE CONSTRAINTS;
DROP TABLE Libro CASCADE CONSTRAINTS;
DROP TABLE Revista CASCADE CONSTRAINTS;
DROP TABLE Video CASCADE CONSTRAINTS;
DROP TABLE Material CASCADE CONSTRAINTS;
DROP TABLE Usuario CASCADE CONSTRAINTS;
DROP TABLE Rector CASCADE CONSTRAINTS;
DROP TABLE Institucion CASCADE CONSTRAINTS;

CREATE TABLE Institucion (
    idInstitucion NUMBER(4) PRIMARY KEY,
    nombre VARCHAR2(50) NOT NULL,
    cantidadAlumnos NUMBER(6) NOT NULL,
    tieneBiblioteca NUMBER(1) NOT NULL CHECK (tieneBiblioteca IN (0, 1)));

CREATE TABLE Rector (
    cedulaR NUMBER(10) PRIMARY KEY,
    nombre VARCHAR2(40) NOT NULL,
    fechaPosesion DATE NOT NULL,
    codInstitucion NUMBER(4) NOT NULL UNIQUE REFERENCES Institucion);

CREATE TABLE Usuario (
    cedula NUMBER(10) PRIMARY KEY,
    nombre VARCHAR2(40) NOT NULL,
    direccion VARCHAR2(50),
    telefono VARCHAR2(15),
    correo VARCHAR2(40),
    profesion VARCHAR2(30),
    codInstitucion NUMBER(4) NOT NULL REFERENCES Institucion);

CREATE TABLE Material (
    codigo NUMBER(8) PRIMARY KEY,
    titulo VARCHAR2(50) NOT NULL,
    fechaEmision DATE,
    escritorRealizador VARCHAR2(40) NOT NULL,
    codInstitucionDona NUMBER(4) REFERENCES Institucion);

CREATE TABLE Libro (
    codigoL NUMBER(8) PRIMARY KEY REFERENCES Material,
    editorial VARCHAR2(30) NOT NULL);

CREATE TABLE Revista (
    codigoR NUMBER(8) PRIMARY KEY REFERENCES Material,
    frecuenciaCirculacion VARCHAR2(20) NOT NULL);

CREATE TABLE Video (
    codigoV NUMBER(8) PRIMARY KEY REFERENCES Material,
    formato VARCHAR2(5) NOT NULL);

CREATE TABLE Prestamo (
    cedUsuario NUMBER(10) REFERENCES Usuario,
    codMaterial NUMBER(8) REFERENCES Material,
    fechaPrestamo DATE,
    fechaDevolucion DATE NOT NULL,
    fechaEntrega DATE,
    valorMulta NUMBER(8) DEFAULT 0 NOT NULL,
    CONSTRAINT llavePrestamo PRIMARY KEY (cedUsuario, codMaterial, fechaPrestamo));

COMMIT;

INSERT INTO Institucion (idInstitucion, nombre, cantidadAlumnos, tieneBiblioteca) VALUES
(1001, 'Colegio San Fernando', 850, 1),
(1002, 'Corporación Universitaria del Pacífico', 4200, 1),
(1003, 'Instituto Técnico Industrial', 620, 0),
(1004, 'Colegio Santa Librada', 1100, 1);

INSERT INTO Rector (cedulaR, nombre, fechaPosesion, codInstitucion) VALUES
(16780123, 'Luis Alberto Mejía', '15/02/2018', 1001),
(31456789, 'Marta Lucía Osorio', '01/08/2020', 1002),
(94512367, 'Hernando Quintero', '10/01/2015', 1003),
(66854321, 'Gloria Patricia Rojas', '20/06/2022', 1004);

INSERT INTO Usuario (cedula, nombre, direccion, telefono, correo, profesion, codInstitucion) VALUES
(1005123456, 'Andrea Torres', 'Calle 5 # 38-20', '3101234567', 'atorres@correo.com', 'Estudiante', 1001),
(1144567890, 'Carlos Ramírez', 'Carrera 15 # 10-45', '3159876543', 'cramirez@correo.com', 'Docente', 1001),
(1107654321, 'Daniela Vargas', 'Av. 6N # 25-10', '3004567812', 'dvargas@correo.com', 'Estudiante', 1002),
(16789012, 'Jorge Salcedo', 'Calle 70 # 4-15', '3207896541', 'jsalcedo@correo.com', 'Ingeniero', 1002),
(31987654, 'Patricia Londoño', 'Carrera 8 # 12-30', '3112345678', 'plondono@correo.com', 'Bibliotecaria', 1003),
(1006789123, 'Sebastián Cruz', 'Calle 13 # 50-22', '3178901234', 'scruz@correo.com', 'Estudiante', 1003),
(66901234, 'Luz Marina Gil', 'Carrera 100 # 14-60', '3023456789', 'lgil@correo.com', 'Docente', 1004),
(1112233445, 'Valentina Ortiz', 'Calle 44 # 3N-18', '3145678901', 'vortiz@correo.com', 'Estudiante', 1004);

INSERT INTO Material (codigo, titulo, fechaEmision, escritorRealizador, codInstitucionDona) VALUES
(20001, 'Cien años de soledad', '05/06/1967', 'Gabriel García Márquez', 1001),
(20002, 'Fundamentos de Bases de Datos', '01/01/2019', 'Abraham Silberschatz', 1002),
(20003, 'El Principito', '06/04/1943', 'Antoine de Saint-Exupéry', NULL),
(20004, 'National Geographic en Español', '01/03/2025', 'Varios autores', 1003),
(20005, 'Semana Edición Especial', '15/09/2024', 'Redacción Semana', 1004),
(20006, 'Muy Interesante', '01/11/2025', 'Redacción Muy Interesante', 1002),
(20007, 'Documental El Sistema Solar', '12/05/2020', 'Equipo Planeta Educativo', 1001),
(20008, 'Curso de Excel Básico', '20/08/2021', 'Academia Digital', 1004),
(20009, 'La Vida de los Océanos', '30/10/2018', 'BBC Earth', NULL);

INSERT INTO Libro (codigoL, editorial) VALUES
(20001, 'Sudamericana'),
(20002, 'Pearson'),
(20003, 'Reynal & Hitchcock');

INSERT INTO Revista (codigoR, frecuenciaCirculacion) VALUES
(20004, 'Mensual'),
(20005, 'Semanal'),
(20006, 'Mensual');

INSERT INTO Video (codigoV, formato) VALUES
(20007, 'DVD'),
(20008, 'CD'),
(20009, 'VHS');

INSERT INTO Prestamo (cedUsuario, codMaterial, fechaPrestamo, fechaDevolucion, fechaEntrega, valorMulta) VALUES
(1005123456, 20001, '10/03/2026', '24/03/2026', '24/03/2026', 0),
(1005123456, 20007, '05/05/2026', '19/05/2026', '25/05/2026', 3000),
(1144567890, 20002, '12/02/2026', '26/02/2026', '05/03/2026', 3500),
(1107654321, 20004, '03/04/2026', '10/04/2026', '10/04/2026', 0),
(1107654321, 20002, '20/08/2026', '03/09/2026', '13/09/2026', 5000),
(16789012, 20005, '15/09/2026', '22/09/2026', '22/09/2026', 0),
(31987654, 20006, '01/10/2026', '15/10/2026', '30/10/2026', 7500),
(1006789123, 20008, '10/10/2026', '24/10/2026', '28/10/2026', 2000),
(1006789123, 20007, '02/11/2026', '16/11/2026', NULL, 0),
(66901234, 20001, '05/11/2026', '19/11/2026', '19/11/2026', 0),
(1112233445, 20008, '08/11/2026', '22/11/2026', '30/11/2026', 4000),
(1112233445, 20009, '14/11/2026', '28/11/2026', '28/11/2026', 0),
(1005123456, 20009, '20/11/2026', '04/12/2026', NULL, 0);

Commit;


-- Muestra los préstamos con multa, con el usuario y el material prestado, de la multa más alta a la más baja
SELECT cedula, nombre, titulo, fechaPrestamo, fechaEntrega, valorMulta FROM Usuario
    INNER JOIN Prestamo ON cedula = cedUsuario
    INNER JOIN Material ON codMaterial = codigo
    WHERE valorMulta > 0
    ORDER BY valorMulta DESC;

-- Muestra los usuarios con 2 o más préstamos, con la cantidad de préstamos y el total de multas con formato
SELECT cedula, nombre, COUNT(codMaterial) AS totalPrestamos, TO_CHAR(SUM(valorMulta), '$999G999G999') AS totalMultas FROM Usuario
    JOIN Prestamo ON cedula = cedUsuario
    GROUP BY cedula, nombre HAVING COUNT(codMaterial) >= 2
    ORDER BY totalPrestamos DESC;

-- Muestra los libros que nunca han sido prestados
SELECT codigo, titulo, editorial FROM Material
    JOIN Libro ON codigo = codigoL
    WHERE NOT EXISTS (SELECT codMaterial FROM Prestamo WHERE codMaterial = codigo);

-- Aumenta 10% la multa de los préstamos de los usuarios que son estudiantes y verifica el cambio
UPDATE Prestamo SET valorMulta = valorMulta * 1.10
    WHERE cedUsuario IN (SELECT cedula FROM Usuario WHERE profesion = 'Estudiante') AND valorMulta > 0;
SELECT * FROM Prestamo WHERE valorMulta > 0;


SET SERVEROUTPUT ON;

-- Función: retorna el total de multas de un usuario por su cedula
CREATE OR REPLACE FUNCTION totalMultasUsuario(cedulaU NUMBER) RETURN NUMBER IS
    totalMultas NUMBER;
BEGIN
    SELECT NVL(SUM(valorMulta), 0) INTO totalMultas
    FROM Prestamo
    WHERE cedUsuario = cedulaU;
    RETURN totalMultas;
END;
/

-- Prueba la función totalMultasUsuario con el usuario 1005123456
DECLARE
    totalM NUMBER;
BEGIN
    totalM := totalMultasUsuario(1005123456);
    dbms_output.put_line('El usuario 1005123456 tiene multas por $' || totalM);
END;
/


-- Procedimiento: lista los préstamos de un usuario y muestra el total de sus multas usando la función anterior
CREATE OR REPLACE PROCEDURE listarPrestamosUsuario(cedulaU NUMBER) IS
    nombreU Usuario.nombre%TYPE;
    CURSOR cursorPrestamos IS
        SELECT titulo, fechaPrestamo, valorMulta FROM Prestamo
        JOIN Material ON codMaterial = codigo
        WHERE cedUsuario = cedulaU
        ORDER BY fechaPrestamo;
BEGIN
    SELECT nombre INTO nombreU FROM Usuario 
    WHERE cedula = cedulaU;
    dbms_output.put_line('Préstamos de ' || nombreU);

    FOR prestamoActual IN cursorPrestamos LOOP
        dbms_output.put_line(prestamoActual.titulo || ' - Prestado: ' || TO_CHAR(prestamoActual.fechaPrestamo, 'DD/MM/YYYY') || ' - Multa: $' || prestamoActual.valorMulta);
    END LOOP;

    dbms_output.put_line('Total multas: $' || totalMultasUsuario(cedulaU));
END;
/

-- Ejecuta el procedimiento listarPrestamosUsuario para el usuario 1005123456
EXECUTE listarPrestamosUsuario(1005123456);