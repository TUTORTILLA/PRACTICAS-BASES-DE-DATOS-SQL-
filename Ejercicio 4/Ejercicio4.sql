DROP DATABASE IF EXISTS gimnasio;
CREATE DATABASE gimnasio;
USE gimnasio;
CREATE TABLE socios (
    id_socio INT AUTO_INCREMENT PRIMARY KEY,
    dni CHAR(9) UNIQUE NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    telefono CHAR(9) UNIQUE,
    email VARCHAR(100) UNIQUE,
    fecha_alta DATE DEFAULT CURRENT_DATE
);
CREATE TABLE entrenadores (
    id_entrenador INT AUTO_INCREMENT PRIMARY KEY,
    dni CHAR(9) UNIQUE NOT NULL,
    nombre VARCHAR(50) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    especialidad ENUM('cardio', 'fuerza', 'yoga', 'crossfit', 'pilates'),
    salario_hora DECIMAL(4,2) CHECK(salario_hora >= 12),
    fecha_contratacion DATE DEFAULT CURRENT_DATE
);
CREATE TABLE clases (
    id_clase INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    id_entrenador INT,
    dia_semana ENUM('Lunes', 'Martes', 'Miercoles', 'Jueves','Viernes','Sabado','Domingo'),
    hora_inicio TIME CHECK(hora_inicio BETWEEN '06:00:00' AND '22:00:00'),
    duracion_minutos INT UNSIGNED CHECK(duracion_minutos BETWEEN 30 AND 120),
    aforo_maximo INT UNSIGNED,
    activa BOOLEAN DEFAULT TRUE
);
CREATE TABLE inscripciones_clases (
    id_socio INT,
    id_clase INT,
    fecha_inscripcion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    asistio BOOLEAN,
    PRIMARY KEY(id_socio,id_clase)
);
CREATE TABLE pagos_membresia (
    id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_socio INT,
    fecha_pago DATE DEFAULT CURRENT_DATE,
    monto DECIMAL(6,2) CHECK(monto>0),
    metodo_pago ENUM('efectivo', 'tarjeta', 'transferencia'),
    mes_cubierto INT CHECK(mes_cubierto BETWEEN 1 AND 12),
    pagado BOOLEAN DEFAULT TRUE
);
CREATE INDEX pagos_por_fecha
    ON pagos_membresia(fecha_pago DESC);
ALTER TABLE clases
    ADD CONSTRAINT FOREIGN KEY (id_entrenador)
    REFERENCES entrenadores(id_entrenador)
    ON DELETE SET NULL ON UPDATE CASCADE;
ALTER TABLE inscripciones_clases
    ADD CONSTRAINT FOREIGN KEY (id_socio)
    REFERENCES socios(id_socio)
    ON DELETE CASCADE ON UPDATE CASCADE,
    ADD CONSTRAINT FOREIGN KEY (id_clase)
    REFERENCES clases(id_clase)
    ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE pagos_membresia
    ADD CONSTRAINT FOREIGN KEY (id_socio)
    REFERENCES socios(id_socio)
    ON DELETE CASCADE ON UPDATE CASCADE;