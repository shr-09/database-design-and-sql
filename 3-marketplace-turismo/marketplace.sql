DROP TABLE DetalleTransaccion CASCADE CONSTRAINTS;
DROP TABLE Transaccion CASCADE CONSTRAINTS;
DROP TABLE Persona CASCADE CONSTRAINTS;
DROP TABLE Institucion CASCADE CONSTRAINTS;
DROP TABLE Cliente CASCADE CONSTRAINTS;
DROP TABLE Noticia CASCADE CONSTRAINTS;
DROP TABLE Contenido CASCADE CONSTRAINTS;
DROP TABLE Servicio CASCADE CONSTRAINTS;
DROP TABLE Item CASCADE CONSTRAINTS;
DROP TABLE Proveedor CASCADE CONSTRAINTS;

CREATE TABLE Proveedor (
    idProveedor NUMBER(4) PRIMARY KEY,
    nombre VARCHAR2(40) NOT NULL,
    ciudad VARCHAR2(30),
    pais VARCHAR2(30),
    correo VARCHAR2(40),
    paginaWeb VARCHAR2(50),
    whatsapp VARCHAR2(15),
    fechaInicioActividades DATE NOT NULL,
    tiposServicio VARCHAR2(60),
    premiosCertificaciones VARCHAR2(80),
    nacionalInternacional VARCHAR2(13) NOT NULL);

CREATE TABLE Item (
    idItem NUMBER(6) PRIMARY KEY,
    nombreTitulo VARCHAR2(50) NOT NULL,
    descripcion VARCHAR2(100),
    fechaPublicacion DATE NOT NULL,
    codProveedor NUMBER(4) NOT NULL REFERENCES Proveedor);

CREATE TABLE Servicio (
    idServicio NUMBER(6) PRIMARY KEY REFERENCES Item,
    precio NUMBER(10) NOT NULL,
    categoria VARCHAR2(30) NOT NULL);

CREATE TABLE Contenido (
    idContenido NUMBER(6) PRIMARY KEY REFERENCES Item,
    formato VARCHAR2(20) NOT NULL);

CREATE TABLE Noticia (
    idNoticia NUMBER(6) PRIMARY KEY REFERENCES Contenido,
    fechaAparicion DATE NOT NULL,
    publicoObjetivo VARCHAR2(40) NOT NULL);

CREATE TABLE Cliente (
    idCliente NUMBER(6) PRIMARY KEY,
    nombre VARCHAR2(40) NOT NULL,
    pais VARCHAR2(30),
    ciudad VARCHAR2(30),
    email VARCHAR2(40),
    telefono VARCHAR2(15));

CREATE TABLE Persona (
    idPersona NUMBER(6) PRIMARY KEY REFERENCES Cliente,
    edad NUMBER(3) NOT NULL,
    genero VARCHAR2(10) NOT NULL);

CREATE TABLE Institucion (
    idInstitucion NUMBER(6) PRIMARY KEY REFERENCES Cliente,
    tipoInstitucion VARCHAR2(30) NOT NULL,
    cantidadPersonas NUMBER(6) NOT NULL,
    interesesEspecificos VARCHAR2(60));

CREATE TABLE Transaccion (
    idTransaccion NUMBER(8) PRIMARY KEY,
    fecha DATE NOT NULL,
    estado VARCHAR2(12) NOT NULL,
    valorTotal NUMBER(10) NOT NULL,
    codCliente NUMBER(6) NOT NULL REFERENCES Cliente);

CREATE TABLE DetalleTransaccion (
    codTransaccion NUMBER(8) REFERENCES Transaccion,
    codServicio NUMBER(6) REFERENCES Servicio,
    cantidad NUMBER(4) NOT NULL,
    precioUnitario NUMBER(10) NOT NULL,
    subtotal NUMBER(10) NOT NULL,
    CONSTRAINT llaveDetalle PRIMARY KEY (codTransaccion, codServicio));

COMMIT;

INSERT INTO Proveedor (idProveedor, nombre, ciudad, pais, correo, paginaWeb, whatsapp, fechaInicioActividades, tiposServicio, premiosCertificaciones, nacionalInternacional) VALUES
(1, 'Estudio Creativo Andino', 'Cali', 'Colombia', 'contacto@creativoandino.com', 'www.creativoandino.com', '3101000001', '12/03/2012', 'Diseño, Branding', 'Premio Nacional de Diseño 2019', 'Nacional'),
(2, 'Global Tech Solutions', 'Austin', 'Estados Unidos', 'info@globaltech.com', 'www.globaltech.com', '3101000002', '05/08/2008', 'Desarrollo de software, Consultoría', 'Certificación ISO 27001', 'Internacional'),
(3, 'Editorial Pacífico Noticias', 'Buenaventura', 'Colombia', 'redaccion@pacificonoticias.com', 'www.pacificonoticias.com', '3101000003', '20/01/2015', 'Contenido periodístico', NULL, 'Nacional'),
(4, 'Marketing Latino Digital', 'Ciudad de México', 'México', 'hola@mkdlatino.com', 'www.mkdlatino.com', '3101000004', '10/06/2018', 'Marketing digital, Redes sociales', 'Reconocimiento Agencia del Año 2022', 'Internacional');

INSERT INTO Item (idItem, nombreTitulo, descripcion, fechaPublicacion, codProveedor) VALUES
(101, 'Diseño de Logo Corporativo', 'Diseño de identidad visual para empresas', '10/01/2025', 1),
(102, 'Desarrollo de Página Web', 'Sitio web a la medida con panel administrativo', '15/02/2025', 2),
(103, 'Consultoría en Ciberseguridad', 'Auditoría y plan de seguridad informática', '20/03/2025', 2),
(104, 'Campaña en Redes Sociales', 'Gestión de contenido y pauta en redes', '05/04/2025', 4),
(105, 'Manual de Marca', 'Guía completa de uso de marca', '12/05/2025', 1),
(106, 'Ampliación del Puerto de Buenaventura', 'Cobertura de las obras de ampliación', '01/06/2025', 3),
(107, 'Festival Petronio Álvarez en Cali', 'Crónica del festival', '18/08/2025', 3),
(108, 'Guía de Tendencias de Marketing 2026', 'Informe descargable sobre tendencias', '10/10/2025', 4);

INSERT INTO Servicio (idServicio, precio, categoria) VALUES
(101, 450000, 'Diseño'),
(102, 3500000, 'Desarrollo'),
(103, 1800000, 'Consultoría'),
(104, 900000, 'Marketing'),
(105, 600000, 'Diseño');

INSERT INTO Contenido (idContenido, formato) VALUES
(106, 'Artículo'),
(107, 'Artículo'),
(108, 'PDF');

INSERT INTO Noticia (idNoticia, fechaAparicion, publicoObjetivo) VALUES
(106, '01/06/2025', 'Público general'),
(107, '18/08/2025', 'Turismo y cultura');

INSERT INTO Cliente (idCliente, nombre, pais, ciudad, email, telefono) VALUES
(1, 'Laura Gómez', 'Colombia', 'Cali', 'laura.gomez@correo.com', '3201110001'),
(2, 'Miguel Soto', 'Colombia', 'Bogotá', 'miguel.soto@correo.com', '3201110002'),
(3, 'Camila Fernández', 'México', 'Guadalajara', 'camila.f@correo.com', '3201110003'),
(4, 'Colegio Nuevo Horizonte', 'Colombia', 'Cali', 'compras@nuevohorizonte.edu.co', '6025550004'),
(5, 'Fundación Manos Unidas', 'Colombia', 'Medellín', 'info@manosunidas.org', '6045550005'),
(6, 'Cámara de Comercio del Sur', 'Colombia', 'Pasto', 'servicios@camarasur.org', '6025550006');

INSERT INTO Persona (idPersona, edad, genero) VALUES
(1, 28, 'Femenino'),
(2, 35, 'Masculino'),
(3, 41, 'Femenino');

INSERT INTO Institucion (idInstitucion, tipoInstitucion, cantidadPersonas, interesesEspecificos) VALUES
(4, 'Educativa', 900, 'Tecnología educativa'),
(5, 'ONG', 45, 'Comunicación y diseño'),
(6, 'Gremial', 300, 'Marketing y ciberseguridad');

INSERT INTO Transaccion (idTransaccion, fecha, estado, valorTotal, codCliente) VALUES
(5001, '10/10/2025', 'Completada', 450000, 1),
(5002, '22/10/2025', 'Completada', 5300000, 4),
(5003, '05/11/2025', 'Completada', 1800000, 5),
(5004, '18/11/2025', 'Pendiente', 900000, 2),
(5005, '02/12/2025', 'Cancelada', 1800000, 3),
(5006, '15/01/2026', 'Completada', 3600000, 6),
(5007, '10/02/2026', 'Completada', 2700000, 4);

INSERT INTO DetalleTransaccion (codTransaccion, codServicio, cantidad, precioUnitario, subtotal) VALUES
(5001, 101, 1, 450000, 450000),
(5002, 102, 1, 3500000, 3500000),
(5002, 103, 1, 1800000, 1800000),
(5003, 101, 2, 450000, 900000),
(5003, 104, 1, 900000, 900000),
(5004, 104, 1, 900000, 900000),
(5005, 103, 1, 1800000, 1800000),
(5006, 103, 1, 1800000, 1800000),
(5006, 104, 2, 900000, 1800000),
(5007, 104, 3, 900000, 2700000);

Commit;


-- Muestra los servicios con precio entre 500.000 y 4.000.000 ofrecidos por proveedores internacionales, con su proveedor, del más caro al más barato (usando INNER JOIN)
SELECT idItem, nombreTitulo, categoria, precio, nombre AS proveedor, nacionalInternacional FROM Item
    INNER JOIN Servicio ON idItem = idServicio
    INNER JOIN Proveedor ON codProveedor = idProveedor
    WHERE precio BETWEEN 500000 AND 4000000 AND nacionalInternacional = 'Internacional'
    ORDER BY precio DESC;

-- Muestra por categoría de servicio las unidades vendidas y el total de ventas (con formato de moneda), solo las categorías con ventas superiores a 2 millones
SELECT categoria, SUM(cantidad) AS unidadesVendidas, TO_CHAR(SUM(subtotal), '$999G999G999') AS totalVentas FROM Servicio
    JOIN DetalleTransaccion ON idServicio = codServicio
    GROUP BY categoria HAVING SUM(subtotal) > 2000000
    ORDER BY SUM(subtotal) DESC;

-- Muestra los servicios que nunca han sido vendidos
SELECT idItem, nombreTitulo, categoria, precio FROM Item
    JOIN Servicio ON idItem = idServicio
    WHERE idServicio NOT IN (SELECT codServicio FROM DetalleTransaccion);

-- Aumenta 5% el precio de los servicios que se han vendido 3 o más unidades en total y verifica el cambio
UPDATE Servicio SET precio = precio * 1.05
    WHERE idServicio IN (SELECT codServicio FROM DetalleTransaccion GROUP BY codServicio HAVING SUM(cantidad) >= 3);
SELECT idServicio, categoria, precio FROM Servicio;


SET SERVEROUTPUT ON;

-- Función: retorna el total vendido de un servicio
CREATE OR REPLACE FUNCTION totalVentasServicio(idServ NUMBER) RETURN NUMBER IS
    totalVentas NUMBER;
BEGIN
    SELECT NVL(SUM(subtotal), 0) INTO totalVentas
    FROM DetalleTransaccion
    WHERE codServicio = idServ;
    RETURN totalVentas;
END;
/

-- Prueba la función totalVentasServicio con el servicio 103
DECLARE
    totalV NUMBER;
BEGIN
    totalV := totalVentasServicio(103);
    dbms_output.put_line('El servicio 103 ha vendido $' || totalV);
END;
/


-- Procedimiento: lista los servicios de una categoría con su precio y lo que han vendido, usando la función
CREATE OR REPLACE PROCEDURE listarServiciosCategoria(Varcategoria VARCHAR2) IS
    CURSOR cursorServicios IS
        SELECT idItem, nombreTitulo, precio FROM Item
        JOIN Servicio ON idItem = idServicio
        WHERE categoria = Varcategoria
        ORDER BY precio DESC;
BEGIN
    dbms_output.put_line('Servicios de la categoría ' || Varcategoria);

    FOR servicioActual IN cursorServicios LOOP
        dbms_output.put_line(servicioActual.nombreTitulo || ' - Precio: $' || servicioActual.precio || ' - Vendido: $' || totalVentasServicio(servicioActual.idItem));
    END LOOP;
END;
/

-- Ejecuta el procedimiento listarServiciosCategoria para la categoría Diseño
EXECUTE listarServiciosCategoria('Diseño');