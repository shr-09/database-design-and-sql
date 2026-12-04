DROP TABLE AlquilaMaterial CASCADE CONSTRAINTS;
DROP TABLE AlquilaCampo CASCADE CONSTRAINTS;
DROP TABLE AsignadoA CASCADE CONSTRAINTS;
DROP TABLE TrabajaEn CASCADE CONSTRAINTS;
DROP TABLE Factura CASCADE CONSTRAINTS;
DROP TABLE CarroGolf CASCADE CONSTRAINTS;
DROP TABLE PalosGolf CASCADE CONSTRAINTS;
DROP TABLE Vestuario CASCADE CONSTRAINTS;
DROP TABLE Material CASCADE CONSTRAINTS;
DROP TABLE Caddie CASCADE CONSTRAINTS;
DROP TABLE Jardinero CASCADE CONSTRAINTS;
DROP TABLE Empleado CASCADE CONSTRAINTS;
DROP TABLE Cliente CASCADE CONSTRAINTS;
DROP TABLE Campo CASCADE CONSTRAINTS;

CREATE TABLE Campo (
    codigoCampo NUMBER(3) PRIMARY KEY,
    nombre VARCHAR2(30) NOT NULL);

CREATE TABLE Empleado (
    codigoEmpleado NUMBER(6) PRIMARY KEY,
    nombre VARCHAR2(30) NOT NULL,
    apellidos VARCHAR2(40) NOT NULL,
    direccion VARCHAR2(50),
    telefono VARCHAR2(15),
    lugarNacimiento VARCHAR2(30),
    numeroHijos NUMBER(2) NOT NULL,
    sexo CHAR(1) NOT NULL,
    casado NUMBER(1) NOT NULL CHECK (casado IN (0, 1)));

CREATE TABLE Caddie (
    codigoCad NUMBER(6) PRIMARY KEY REFERENCES Empleado,
    edad NUMBER(3) NOT NULL,
    estatura NUMBER(3,2) NOT NULL,
    experienciaGolf NUMBER(2) NOT NULL,
    peso NUMBER(5,2) NOT NULL);

CREATE TABLE Jardinero (
    codigoJar NUMBER(6) PRIMARY KEY REFERENCES Empleado,
    tieneEstudiosBotanica NUMBER(1) NOT NULL CHECK (tieneEstudiosBotanica IN (0, 1)),
    sabeArreglarTuberias NUMBER(1) NOT NULL CHECK (sabeArreglarTuberias IN (0, 1)));

CREATE TABLE TrabajaEn (
    codCampo NUMBER(3) REFERENCES Campo,
    codEmpleado NUMBER(6) REFERENCES Empleado,
    CONSTRAINT llaveTrabajaEn PRIMARY KEY (codCampo, codEmpleado));

CREATE TABLE Cliente (
    cedula NUMBER(10) PRIMARY KEY,
    nombre VARCHAR2(40) NOT NULL,
    direccion VARCHAR2(50),
    correo VARCHAR2(40),
    celular1 VARCHAR2(15) NOT NULL,
    celular2 VARCHAR2(15));

CREATE TABLE AlquilaCampo (
    cedCliente NUMBER(10) REFERENCES Cliente,
    codCampo NUMBER(3) REFERENCES Campo,
    fecha DATE,
    horaInicio NUMBER(2),
    horaFin NUMBER(2) NOT NULL,
    CONSTRAINT llaveAlquilaCampo PRIMARY KEY (cedCliente, codCampo, fecha, horaInicio));

CREATE TABLE AsignadoA (
    cedCliente NUMBER(10) REFERENCES Cliente,
    codCaddie NUMBER(6) REFERENCES Caddie,
    fecha DATE,
    horaInicio NUMBER(2),
    horaFin NUMBER(2) NOT NULL,
    CONSTRAINT llaveAsignadoA PRIMARY KEY (cedCliente, codCaddie, fecha, horaInicio));

CREATE TABLE Material (
    codigoMaterial NUMBER(6) PRIMARY KEY,
    nombreMaterial VARCHAR2(40) NOT NULL,
    precioCompra NUMBER(10) NOT NULL,
    precioAlquilerHora NUMBER(8) NOT NULL,
    fechaCompra DATE NOT NULL,
    horasAlquiladasTotales NUMBER(6) DEFAULT 0 NOT NULL);

CREATE TABLE CarroGolf (
    codigoCG NUMBER(6) PRIMARY KEY REFERENCES Material,
    cilindraje NUMBER(5) NOT NULL,
    numeroPuestos NUMBER(2) NOT NULL,
    tienePortapalos NUMBER(1) NOT NULL CHECK (tienePortapalos IN (0, 1)));

CREATE TABLE PalosGolf (
    codigoPG NUMBER(6) PRIMARY KEY REFERENCES Material,
    calidad VARCHAR2(15) NOT NULL);

CREATE TABLE Vestuario (
    codigoV NUMBER(6) PRIMARY KEY REFERENCES Material,
    talla VARCHAR2(5) NOT NULL,
    numeroCalzado NUMBER(2),
    color VARCHAR2(15) NOT NULL,
    equipoLlevaGorra NUMBER(1) NOT NULL CHECK (equipoLlevaGorra IN (0, 1)));

CREATE TABLE AlquilaMaterial (
    cedCliente NUMBER(10) REFERENCES Cliente,
    codMaterial NUMBER(6) REFERENCES Material,
    fecha DATE,
    horasAlquiladas NUMBER(3) NOT NULL,
    CONSTRAINT llaveAlquilaMaterial PRIMARY KEY (cedCliente, codMaterial, fecha));

CREATE TABLE Factura (
    numeroFactura NUMBER(8) PRIMARY KEY,
    fecha DATE NOT NULL,
    valor NUMBER(10) NOT NULL,
    estado VARCHAR2(10) NOT NULL,
    cedCliente NUMBER(10) NOT NULL REFERENCES Cliente);

COMMIT;

INSERT INTO Campo (codigoCampo, nombre) VALUES
(1, 'Campo Los Robles'),
(2, 'Campo La Pradera'),
(3, 'Campo El Mirador');

INSERT INTO Empleado (codigoEmpleado, nombre, apellidos, direccion, telefono, lugarNacimiento, numeroHijos, sexo, casado) VALUES
(500101, 'Julián', 'Restrepo Ocampo', 'Calle 9 # 22-14', '3101112233', 'Cali', 2, 'M', 1),
(500102, 'Camilo', 'Hurtado Silva', 'Carrera 24 # 5-60', '3112223344', 'Palmira', 0, 'M', 0),
(500103, 'Andrés', 'Mosquera Ríos', 'Calle 34 # 8-12', '3123334455', 'Buenaventura', 1, 'M', 1),
(500104, 'Rosa', 'Cifuentes Gil', 'Av. 3N # 40-25', '3134445566', 'Tuluá', 3, 'F', 1),
(500105, 'Hugo', 'Lenis Cardona', 'Carrera 56 # 11-08', '3145556677', 'Cali', 2, 'M', 1),
(500106, 'Marcela', 'Duque Pardo', 'Calle 18 # 100-30', '3156667788', 'Popayán', 0, 'F', 0);

INSERT INTO Caddie (codigoCad, edad, estatura, experienciaGolf, peso) VALUES
(500101, 34, 1.75, 8, 78.5),
(500102, 23, 1.80, 2, 72.0),
(500103, 29, 1.72, 5, 70.3);

INSERT INTO Jardinero (codigoJar, tieneEstudiosBotanica, sabeArreglarTuberias) VALUES
(500104, 1, 0),
(500105, 0, 1);

INSERT INTO TrabajaEn (codCampo, codEmpleado) VALUES
(1, 500101),
(1, 500102),
(1, 500104),
(2, 500103),
(2, 500105),
(2, 500106),
(3, 500101),
(3, 500105);

INSERT INTO Cliente (cedula, nombre, direccion, correo, celular1, celular2) VALUES
(1005234567, 'Felipe Cabal', 'Calle 4 # 30-18', 'fcabal@correo.com', '3101010101', NULL),
(1143987654, 'Mariana Lozano', 'Av. 8N # 20-44', 'mlozano@correo.com', '3112020202', '3152020202'),
(16456789, 'Ricardo Bonilla', 'Carrera 40 # 15-90', 'rbonilla@correo.com', '3123030303', NULL),
(31654321, 'Sandra Millán', 'Calle 25 # 70-12', 'smillan@correo.com', '3134040404', '3164040404'),
(94789012, 'Oscar Henao', 'Carrera 1 # 60-35', 'ohenao@correo.com', '3145050505', NULL);

INSERT INTO AlquilaCampo (cedCliente, codCampo, fecha, horaInicio, horaFin) VALUES
(1005234567, 1, '05/11/2026', 7, 11),
(1005234567, 2, '19/11/2026', 8, 12),
(1143987654, 1, '07/11/2026', 9, 14),
(1143987654, 3, '21/11/2026', 8, 11),
(16456789, 3, '12/11/2026', 6, 10),
(31654321, 2, '14/11/2026', 10, 16),
(31654321, 1, '28/11/2026', 7, 13);

INSERT INTO AsignadoA (cedCliente, codCaddie, fecha, horaInicio, horaFin) VALUES
(1005234567, 500101, '05/11/2026', 7, 11),
(1143987654, 500101, '07/11/2026', 9, 14),
(1143987654, 500102, '21/11/2026', 8, 11),
(16456789, 500102, '12/11/2026', 6, 10),
(31654321, 500103, '14/11/2026', 10, 16),
(31654321, 500101, '28/11/2026', 7, 13);

INSERT INTO Material (codigoMaterial, nombreMaterial, precioCompra, precioAlquilerHora, fechaCompra, horasAlquiladasTotales) VALUES
(7001, 'Carro Club Car Precedent', 18000000, 45000, '10/01/2023', 15),
(7002, 'Carro Yamaha Drive', 15000000, 40000, '15/06/2022', 9),
(7003, 'Set Palos Profesional Titleist', 6500000, 30000, '20/03/2024', 10),
(7004, 'Set Palos Principiante Wilson', 1800000, 15000, '05/09/2024', 4),
(7005, 'Camiseta Polo Club', 90000, 5000, '12/02/2025', 3),
(7006, 'Zapatos de Golf FootJoy', 450000, 10000, '12/02/2025', 5);

INSERT INTO CarroGolf (codigoCG, cilindraje, numeroPuestos, tienePortapalos) VALUES
(7001, 400, 4, 1),
(7002, 357, 2, 0);

INSERT INTO PalosGolf (codigoPG, calidad) VALUES
(7003, 'Alta'),
(7004, 'Básica');

INSERT INTO Vestuario (codigoV, talla, numeroCalzado, color, equipoLlevaGorra) VALUES
(7005, 'M', NULL, 'Blanco', 1),
(7006, 'L', 42, 'Negro', 0);

INSERT INTO AlquilaMaterial (cedCliente, codMaterial, fecha, horasAlquiladas) VALUES
(1005234567, 7001, '05/11/2026', 4),
(1005234567, 7003, '05/11/2026', 4),
(1143987654, 7001, '07/11/2026', 5),
(1143987654, 7006, '07/11/2026', 5),
(1143987654, 7002, '21/11/2026', 3),
(1143987654, 7005, '21/11/2026', 3),
(16456789, 7004, '12/11/2026', 4),
(31654321, 7002, '14/11/2026', 6),
(31654321, 7001, '28/11/2026', 6),
(31654321, 7003, '28/11/2026', 6);

INSERT INTO Factura (numeroFactura, fecha, valor, estado, cedCliente) VALUES
(90001, '05/11/2026', 320000, 'Pagada', 1005234567),
(90002, '19/11/2026', 150000, 'Pagada', 1005234567),
(90003, '07/11/2026', 410000, 'Pagada', 1143987654),
(90004, '21/11/2026', 180000, 'Pendiente', 1143987654),
(90005, '12/11/2026', 95000, 'Pagada', 16456789),
(90006, '14/11/2026', 520000, 'Pendiente', 31654321),
(90007, '28/11/2026', 610000, 'Pendiente', 31654321);

Commit;


-- Muestra los caddies con más de 3 años de experiencia que han sido asignados a clientes, con el cliente y el horario, del más reciente al más antiguo (usando INNER JOIN)
SELECT codigoEmpleado, E.nombre, apellidos, experienciaGolf, CL.nombre AS cliente, fecha, horaInicio, horaFin FROM Empleado E
    INNER JOIN Caddie ON codigoEmpleado = codigoCad
    INNER JOIN AsignadoA ON codigoCad = codCaddie
    INNER JOIN Cliente CL ON cedCliente = cedula
    WHERE experienciaGolf > 3
    ORDER BY fecha DESC;

-- Muestra cada material con la cantidad de veces que se alquiló, el total de horas alquiladas y el ingreso generado (con formato de moneda), solo los que suman 5 o más horas
SELECT nombreMaterial, COUNT(cedCliente) AS vecesAlquilado, SUM(horasAlquiladas) AS totalHoras, TO_CHAR(SUM(horasAlquiladas * precioAlquilerHora), '$999G999G999') AS ingresos FROM Material
    JOIN AlquilaMaterial ON codigoMaterial = codMaterial
    GROUP BY codigoMaterial, nombreMaterial HAVING SUM(horasAlquiladas) >= 5
    ORDER BY SUM(horasAlquiladas) DESC;

-- Muestra las facturas cuyo valor es mayor al valor promedio de todas las facturas, con el nombre del cliente
SELECT numeroFactura, nombre, fecha, valor, estado FROM Factura
    JOIN Cliente ON cedCliente = cedula
    WHERE valor > (SELECT AVG(valor) FROM Factura)
    ORDER BY valor DESC;

-- Aumenta 10% el precio de alquiler por hora de los carros de golf con más de 8 horas alquiladas en total y verifica el cambio
UPDATE Material SET precioAlquilerHora = precioAlquilerHora * 1.10
    WHERE codigoMaterial IN (SELECT codigoCG FROM CarroGolf) AND horasAlquiladasTotales > 8;
SELECT codigoMaterial, nombreMaterial, precioAlquilerHora, horasAlquiladasTotales FROM Material
    WHERE codigoMaterial IN (SELECT codigoCG FROM CarroGolf);


SET SERVEROUTPUT ON;

-- Función: retorna el total de horas de campo que ha alquilado un cliente
CREATE OR REPLACE FUNCTION horasCampoCliente(cedulaC NUMBER) RETURN NUMBER IS
    totalHoras NUMBER;
BEGIN
    SELECT NVL(SUM(horaFin - horaInicio), 0) INTO totalHoras
    FROM AlquilaCampo
    WHERE cedCliente = cedulaC;
    RETURN totalHoras;
END;
/

-- Prueba la función horasCampoCliente con el cliente 31654321
DECLARE
    totalH NUMBER;
BEGIN
    totalH := horasCampoCliente(31654321);
    dbms_output.put_line('El cliente 31654321 alquiló ' || totalH || ' horas de campo.');
END;
/


-- Procedimiento: clasifica a un cliente según sus horas de campo (10 o más: Oro, 5 o más: Plata, menos de 5: Bronce) usando la función anterior
CREATE OR REPLACE PROCEDURE clasificarCliente(cedulaC NUMBER) IS
    nombreCl Cliente.nombre%TYPE;
    horas NUMBER;
BEGIN
    SELECT nombre INTO nombreCl FROM Cliente 
    WHERE cedula = cedulaC;
    horas := horasCampoCliente(cedulaC);

    IF horas >= 10 THEN
        dbms_output.put_line(nombreCl || ' es cliente Oro con ' || horas || ' horas.');
    ELSIF horas >= 5 THEN
        dbms_output.put_line(nombreCl || ' es cliente Plata con ' || horas || ' horas.');
    ELSE
        dbms_output.put_line(nombreCl || ' es cliente Bronce con ' || horas || ' horas.');
    END IF;
END;
/

-- Ejecuta el procedimiento clasificarCliente para el cliente 31654321
EXECUTE clasificarCliente(31654321);