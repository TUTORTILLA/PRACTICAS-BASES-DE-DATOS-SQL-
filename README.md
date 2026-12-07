# Ejercicios U.T. 4 – El lenguaje SQL como DDL

Este repositorio contiene las especificaciones y requerimientos para la implementación de bases de datos en **MySQL** utilizando el **Lenguaje de Definición de Datos (DDL)** (`CREATE`, `ALTER`, `DROP`, `INDEX`, restricciones de integridad y acciones referenciales).

---

## Tabla de Contenidos

1. [Ejercicio 1: Gestión de Pubs y Empleados](#ejercicio-1-gestión-de-pubs-y-empleados)
2. [Ejercicio 2: Clínica Veterinaria](#ejercicio-2-clínica-veterinaria)
3. [Ejercicio 3: Gestión de Hotel](#ejercicio-3-gestión-de-hotel)
4. [Ejercicio 4: Gestión de Gimnasio Moderno](#ejercicio-4-gestión-de-gimnasio-moderno)
5. [Ejercicio 5: Tienda de Electrónica](#ejercicio-5-tienda-de-electrónica)
6. [Ejercicio 6: Fiestas y Grupos Musicales](#ejercicio-6-fiestas-y-grupos-musicales)
7. [Ejercicio 7: Videoclub / Archivo de Películas](#ejercicio-7-videoclub--archivo-de-películas)

---

## Ejercicio 1: Gestión de Pubs y Empleados

Implementar el modelo relacional correspondiente en MySQL respetando las claves primarias (marcadas con `#`) y las siguientes reglas:

### Esquema de Tablas
* **`LOCALIDAD`**: `#COD_LOCALIDAD`, `NOMBRE`
* **`PUB`**: `#COD_PUB`, `NOMBRE`, `LICENCIA_FISCAL`, `DOMICILIO`, `FECHA_APERTURA`, `HORARIO`, `COD_LOCALIDAD`
* **`TITULAR`**: `#DNI_TITULAR`, `NOMBRE`, `DOMICILIO`, `COD_PUB`
* **`EXISTENCIAS`**: `#COD_ARTICULO`, `NOMBRE`, `CANTIDAD`, `PRECIO`, `COD_PUB`
* **`EMPLEADO`**: `#DNI_EMPLEADO`, `NOMBRE`, `DOMICILIO`
* **`PUB_EMPLEADO`**: `#COD_PUB`, `#DNI_EMPLEADO`, `#FUNCION`

### Restricciones y Requerimientos
* Utilizar el tipo de dato más apropiado posible.
* Los campos de `DOMICILIO` son los **únicos** que permiten valores nulos (`NULL`).
* No es posible dar de alta existencias a precio `0` o inferior (`PRECIO > 0`).
* El campo `FUNCION` de `PUB_EMPLEADO` solo admite los valores `"camarero"`, `"seguridad"` o `"limpieza"`.
* Los valores decimales de precio deben permitir importes superiores a `100 €` (ej. `DECIMAL(6,2)`).
* **Claves foráneas:** Deben añadirse mediante sentencias `ALTER TABLE` manteniendo la integridad referencial.
* **Índice:** Crear un índice sobre la tabla `PUB` que ordene por `FECHA_APERTURA` de forma **descendente**.

---

## Ejercicio 2: Clínica Veterinaria

Creación y modificación progresiva de tablas mediante sentencias `CREATE` y `ALTER`:

### 1. Tabla `perros`
* `nombre`: cadena de hasta 25 caracteres, obligatoria (`NOT NULL`).
* `dni_dueno`: cadena de 9 caracteres exactos (`CHAR(9)`).
* `color_pelaje`: cadena de hasta 25 caracteres.
* `tipo_pelaje`: valores permitidos `"corto"`, `"largo"` o `"lana"`.
* `sexo`: `'M'` o `'F'`.
* `adoptado`: booleano (`BOOLEAN`).
* **Clave Primaria:** Compuesta por `dni_dueno` y `nombre`.

### 2. Tabla `veterinarios`
* `num_colegiado`: código alfanumérico de 25 caracteres (**Clave Primaria**).
* `fecha_incorporacion`: por defecto la fecha de entrada en la BBDD.
* `especialidad`: valores permitidos `"caninos"`, `"felinos"`, `"pequeños mamíferos"`, `"anfibios y reptiles"`, `"bovinos y ovinos"` o `"equinos"`.

### 3. Modificación de `perros` (`ALTER TABLE`)
* Añadir columna `veterinario` como **Clave Foránea** referenciando a `veterinarios`.
* Añadir columna `raza`.

### 4. Tabla `auxiliares`
* `codigo_auxiliar`: código alfanumérico de 15 caracteres (**Clave Primaria**).
* `hora_entrada`: por defecto `09:00:00`.
* `hora_salida`: por defecto `17:00:00`.
* `salario`: decimal con restricción `>= 1400`.

### 5. Tabla `al_cargo`
* Relación N:M entre `veterinario` y `auxiliar`.
* **Clave Primaria:** Compuesta por `(veterinario, auxiliar)`.

### 6. Tabla `tratamiento`
* Relaciona un perro con el veterinario que lo trató.
* `precio`: obligatorio (`NOT NULL`) y `>= 0`.
* `fecha_fin`: por defecto el mismo día que empieza.
* `descripcion`: detalle del tratamiento realizado.

### 7. Tabla `sala_consulta` y Modificación de `tratamiento`
* Crear `sala_consulta` con un entero autoincremental (`AUTO_INCREMENT`) y `descripcion`.
* Modificar `tratamiento` (`ALTER TABLE`) para añadir clave foránea hacia `sala_consulta` y una columna `descuento` con valor por defecto `0`.

---

## Ejercicio 3: Gestión de Hotel

Base de datos para administrar clientes, habitaciones, reservas y servicios adicionales:

1. **`clientes`**:
   * `id_cliente` (PK, `AUTO_INCREMENT`), `nombre` (`VARCHAR(50)`, `NOT NULL`), `apellidos` (`VARCHAR(100)`, `NOT NULL`), `dni` (`CHAR(9)`, `UNIQUE`, `NOT NULL`), `telefono` (`CHAR(9)`), `email` (`VARCHAR(100)`, `UNIQUE`), `fecha_registro` (`DATE`, por defecto fecha actual).
2. **`habitaciones`**:
   * `numero_habitacion` (PK, `INT`), `tipo` (`"individual"`, `"doble"`, `"suite"`, `"familiar"`), `capacidad` (`INT` positivo), `precio_noche` (`DECIMAL` 2 decimales, `> 0`), `disponible` (`BOOLEAN`, por defecto `TRUE`), `descripcion` (`VARCHAR(200)`, opcional).
3. **`reservas`**:
   * `id_reserva` (PK, `AUTO_INCREMENT`), `id_cliente` (FK), `numero_habitacion` (FK), `fecha_entrada` (`DATE`, `NOT NULL`), `fecha_salida` (`DATE`, `NOT NULL`), `estado` (`"confirmada"`, `"cancelada"`, `"finalizada"`), `total` (`DECIMAL` 2 decimales).
4. **`servicios`**:
   * `id_servicio` (PK, `AUTO_INCREMENT`), `nombre` (`VARCHAR(50)`, `NOT NULL`), `precio` (`DECIMAL` 2 decimales, `>= 0`), `descripcion` (`VARCHAR(150)`).
5. **`reserva_servicios`**:
   * `id_reserva` (FK), `id_servicio` (FK), `cantidad` (`INT` positivo, por defecto `1`), `subtotal` (`DECIMAL` 2 decimales).
* **Índice:** Crear un índice sobre `fecha_entrada` en `reservas` en orden **ascendente**.

---

## Ejercicio 4: Gestión de Gimnasio Moderno

1. **`socios`**: `id_socio` (PK, `AUTO_INCREMENT`), `dni` (`CHAR(9)`, `UNIQUE`, `NOT NULL`), `nombre` (`VARCHAR(50)`, `NOT NULL`), `apellidos` (`VARCHAR(100)`, `NOT NULL`), `fecha_nacimiento` (`DATE`, `NOT NULL`), `telefono` (`CHAR(9)`, `UNIQUE`), `email` (`VARCHAR(100)`, `UNIQUE`), `fecha_alta` (`DATE`, por defecto fecha actual).
2. **`entrenadores`**: `id_entrenador` (PK, `AUTO_INCREMENT`), `dni` (`CHAR(9)`, `UNIQUE`, `NOT NULL`), `nombre` (`VARCHAR(50)`, `NOT NULL`), `apellidos` (`VARCHAR(100)`, `NOT NULL`), `especialidad` (`"cardio"`, `"fuerza"`, `"yoga"`, `"crossfit"`, `"pilates"`), `salario_hora` (`DECIMAL` 2 decimales, `>= 12`), `fecha_contratacion` (`DATE`, por defecto fecha actual).
3. **`clases`**: `id_clase` (PK, `AUTO_INCREMENT`), `nombre` (`VARCHAR(50)`, `NOT NULL`), `id_entrenador` (FK), `dia_semana` (`"Lunes"` a `"Domingo"`), `hora_inicio` (`TIME`, `NOT NULL`, entre `06:00` y `22:00`), `duracion_minutos` (`INT` positivo, entre `30` y `120`), `aforo_maximo` (`INT` positivo), `activa` (`BOOLEAN`, por defecto `TRUE`).
4. **`inscripciones_clases`**: `id_socio` (FK), `id_clase` (FK), `fecha_inscripcion` (`DATETIME`/`TIMESTAMP`, por defecto fecha y hora actual), `asistio` (`BOOLEAN`, permite `NULL`).
5. **`pagos_membresia`**: `id_pago` (PK, `AUTO_INCREMENT`), `id_socio` (FK), `fecha_pago` (`DATE`, por defecto fecha actual), `monto` (`DECIMAL` 2 decimales, `> 0`), `metodo_pago` (`"efectivo"`, `"tarjeta"`, `"transferencia"`), `mes_cubierto` (`INT` positivo, `1` a `12`), `pagado` (`BOOLEAN`, por defecto `TRUE`).
* **Índice:** Crear un índice sobre `fecha_pago` en `pagos_membresia` en orden **descendente**.

---

## Ejercicio 5: Tienda de Electrónica

1. **`productos`**: `id_producto` (PK, `AUTO_INCREMENT`), `nombre` (`VARCHAR(100)`, `NOT NULL`), `categoria` (`"smartphone"`, `"portátil"`, `"tablet"`, `"accesorio"`, `"componente"`), `marca` (`VARCHAR(50)`, `NOT NULL`), `precio_venta` (`DECIMAL` 2 decimales, `> 0`), `stock` (`INT`, `>= 0`), `stock_minimo` (`INT` positivo), `activo` (`BOOLEAN`, por defecto `TRUE`).
2. **`proveedores`**: `id_proveedor` (PK, `AUTO_INCREMENT`), `nombre` (`VARCHAR(100)`, `NOT NULL`), `cif` (`CHAR(9)`, `UNIQUE`, `NOT NULL`), `telefono` (`CHAR(9)`), `email` (`VARCHAR(100)`, `UNIQUE`), `direccion` (`VARCHAR(200)`), `fecha_alta` (`DATE`, por defecto fecha actual).
3. **`pedidos_proveedor`**: `id_pedido` (PK, `AUTO_INCREMENT`), `id_proveedor` (FK), `fecha_pedido` (`DATE`, por defecto fecha actual), `fecha_entrega_estimada` (`DATE`, `NOT NULL`), `estado` (`"pendiente"`, `"enviado"`, `"recibido"`, `"cancelado"`), `total_pedido` (`DECIMAL` 2 decimales, `> 0`).
4. **`detalle_pedido`**: `id_pedido` (FK), `id_producto` (FK), `cantidad` (`INT`, `> 0`), `precio_compra` (`DECIMAL` 2 decimales, `> 0`).
5. **`ventas`**: `id_venta` (PK, `AUTO_INCREMENT`), `fecha_venta` (`DATETIME`/`TIMESTAMP`, por defecto fecha y hora actual), `id_producto` (FK), `cantidad` (`INT`, `> 0`), `precio_unitario` (`DECIMAL` 2 decimales), `total_venta` (`DECIMAL` 2 decimales), `metodo_pago` (`"efectivo"`, `"tarjeta"`, `"online"`).
* **Restricción:** Ningún producto puede tener un `stock` inferior a `0`.
* **Índice:** Crear un índice sobre `fecha_venta` en `ventas` en orden **descendente**.

---

## Ejercicio 6: Fiestas y Grupos Musicales

Implementación a partir del siguiente grafo relacional:

* `Grupo_musical(Nombre, año_formacion, precio_evento, numero_componentes)`
* `Contrata(Nombre_municipio, Nombre_grupo, fecha_evento)`
* `Municipio(Nombre, numero_habitantes, superficie, presupuesto_ultimas_fiestas)`
* `Peña(Nombre, numero_socios, año_formacion, Nombre_municipio)`

### Reglas de Integridad
* La `fecha_evento` por defecto será la fecha de entrada al sistema.
* El `año_formacion` de una peña por defecto será el año de entrada al sistema.
* El `precio_evento` será como mínimo `1000 €` y tendrá como máximo 4 cifras enteras (`DECIMAL(6,2)`).
* Todas las columnas son obligatorias (`NOT NULL`), **excepto** `presupuesto_ultimas_fiestas`.
* Seleccionar los tipos de datos más apropiados y las acciones referenciales (`ON DELETE` / `ON UPDATE`) adecuadas para cada clave foránea.

---

## Ejercicio 7: Videoclub / Archivo de Películas

Implementación a partir del siguiente grafo relacional y sus políticas de integridad referencial (`DC/UC` = `ON DELETE CASCADE ON UPDATE CASCADE`, `DR/UC` = `ON DELETE RESTRICT ON UPDATE CASCADE`):

* `SOCIO(Número, Nombre, Dirección, Teléfono, Edad)`
* `Sacar(Número, Título, Director, Año, fecha)` → FK a `SOCIO` (`DC/UC`) y FK a `PELICULAS` (`DC/UC`).
* `PELICULAS(Título, Director, Año, Género, Num_serie)` → FK a `ARCHIVADOR` (`DR/UC`).
* `ARCHIVADOR(Num_serie, Estantería, Ubicación, Fecha_compra)`

### Reglas de Integridad
* La `fecha` de la tabla `Sacar` y la `Fecha_compra` de `ARCHIVADOR` tendrán por defecto la fecha de entrada al sistema.
* La `Edad` del socio debe ser de al menos `18` años (`CHECK (Edad >= 18)`).
* El `Teléfono` del socio debe ser único (`UNIQUE`).
* `Num_serie` (en `ARCHIVADOR`) y `Número` (en `SOCIO`) deben generarse automáticamente (`AUTO_INCREMENT`).
* Todas las columnas son obligatorias (`NOT NULL`) y deben emplear el tipo de dato más apropiado.
