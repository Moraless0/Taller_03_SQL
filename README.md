# Veterinaria Mi Mejor Amigo

Este es un proyecto de base de datos para la veterinaria **Mi Mejor Amigo**. La idea es organizar toda la información de los clientes, sus mascotas, los servicios que ofrecen, las visitas al centro y los tratamientos que se recetan. Con una base de datos se puede llevar un control más ordenado y evitar perder registros importantes.

## Descripción del proyecto

Se diseñó una base de datos relacional en MySQL que permita registrar dueños, mascotas, servicios, visitas y tratamientos. El objetivo principal es poder consultar fácilmente el historial de atención de cada mascota y mantener un control de los servicios y tratamientos recibidos.

## Estructura de la base de datos

La base de datos está organizada en cinco entidades principales:

- **Dueño**: almacena la cédula, nombre completo, teléfono y dirección de la persona responsable de la mascota.
- **Mascota**: guarda el nombre, la especie, la raza, la edad, el sexo y el estado de vacunación. Cada mascota pertenece a un único dueño.
- **Servicio**: contiene los servicios que ofrece la veterinaria, como baño, consulta o vacunación, con su descripción y precio base.
- **Visita**: registra cada vez que una mascota es atendida, indicando qué servicio recibió y en qué fecha.
- **Tratamiento**: guarda los tratamientos que el veterinario receta durante una visita, con su nombre y observaciones.

## Relaciones

Las principales relaciones del modelo son:

- Un **dueño** puede tener una o varias **mascotas**.
- Una **mascota** pertenece a un solo dueño.
- Una **mascota** puede tener varias **visitas**.
- Una **visita** corresponde a una sola **mascota**.
- En cada **visita** se realiza un único **servicio**.
- Un **servicio** puede aparecer en muchas visitas.
- Una **visita** puede tener uno o varios **tratamientos**.
- Un **tratamiento** pertenece a una sola **visita**.


## Consultas

El archivo `consultas.sql` incluye consultas de ejemplo que demuestran el uso de:

- Creación de tabla a partir de una consulta.
- Alias en campos y subconsultas.
- Funciones de agregación como `COUNT`, `AVG` y `MAX`.
- Alias en funciones de agregación.
- Funciones de texto como `CONCAT`, `UPPER`, `LOWER`, `LENGTH`, `SUBSTRING`, `TRIM`.
- `ROUND` e `IF` en campos.
- `JOIN`, `ORDER BY` y `GROUP BY`.

No es necesario copiar las 15 consultas en este documento; están listas para ejecutarse en el orden correcto.

## Diagrama

A continuación se puede ver el diagrama UML E-R del proyecto:

![Diagrama UML E-R](./Diagrama_Veterinaria.png)

## Datos de prueba

El archivo `datos.sql` incluye datos de prueba con las cantidades solicitadas:

- 5 dueños
- 10 mascotas
- 5 servicios
- 10 visitas
- 5 tratamientos


## Autor

Henry Morales