# Sistema para una Biblioteca Pública

## Requerimientos del Negocio
Se requiere diseñar una base de datos para una Biblioteca que prestará sus servicios únicamente a los docentes de las Instituciones Públicas de la ciudad.

*   **Usuarios:** Se debe almacenar cédula, nombre, dirección, teléfono, correo electrónico y profesión.
*   **Materiales:** Los usuarios podrán solicitar préstamos de diferentes tipos de material (libros, revistas o videos). De los materiales se almacena código, título, fecha de emisión y escritor o realizador. Adicionalmente: para los libros, la editorial; para las revistas, la frecuencia de circulación; y para los videos, el formato (VHS, CD, DVD).
*   **Préstamos:** Cada vez que un usuario realiza un préstamo, se debe almacenar la fecha del préstamo, la fecha definida para la devolución, la fecha real de entrega y el valor de la multa (si la tuvo).
*   **Instituciones:** Los docentes deben estar vinculados a una y solo una institución educativa pública. De las instituciones se desea almacenar el nombre, cantidad de alumnos y si poseen o no una biblioteca. Una institución podrá donar material a la biblioteca, pero no a la inversa.
*   **Rectores:** Se desea guardar la cédula, nombre y fecha de posesión en el cargo de los rectores de cada institución (asignados a un solo colegio).
