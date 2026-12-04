# Sistema de Información para un Club de Golf

## Requerimientos del Negocio
Se requiere diseñar un modelo para el funcionamiento de un Club de Golf.

*   **Campos y Alquileres:** El club dispone de varios campos que pueden ser alquilados por los clientes durante un intervalo de tiempo.
*   **Clientes:** Se almacena cédula, nombre completo, dirección, correo y celular (máximo 2 números).
*   **Materiales:** Los clientes pueden alquilar distintos materiales. Se desea saber: nombre, precio de alquiler por hora, precio de compra y cuántas horas se ha alquilado desde su fecha de compra (para amortización). Se distinguen tres tipos: Carros de golf (cilindraje, número de puestos, portapalos), Palos de golf (calidad) y Vestuario (talla, número de calzado, color, si lleva gorra).
*   **Facturación:** Control de facturas por cliente, especialmente las pendientes de pago.
*   **Empleados:** Se dividen en Caddies (asignados a clientes en intervalos de tiempo; se guarda edad, experiencia, peso, estatura) y Jardineros (se guarda si tienen estudios de botánica y si saben arreglar tuberías de riego). De todos los empleados se guarda: nombre, apellidos, dirección, lugar de nacimiento, teléfono, número de hijos, sexo y estado civil. Todo empleado está asociado a uno o varios campos.
