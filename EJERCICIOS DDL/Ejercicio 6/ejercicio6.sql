CREATE TABLE grupo_musical(
    nombre VARCHAR(15) PRIMARY KEY,
    año_formación YEAR NOT NULL,
    precio_evento DECIMAL(6,2) CHECK(precio_evento >= 1000) NOT NULL,
    numero_componentes INT NOT NULL
);


CREATE TABLE municipio(
    nombre VARCHAR(50) PRIMARY KEY,
    numero_habitantes INT NOT NULL,
    superficie DECIMAL(10, 2) NOT NULL,
    presupuesto_ultimas_fiestas DECIMAL(8,2)
);

CREATE TABLE contrata(
    nombre_grupo VARCHAR(15),
    nombre_municipio VARCHAR(50),
    fecha_evento DATE NOT NULL DEFAULT (CURRENT_DATE),

    PRIMARY KEY(nombre_grupo, nombre_municipio, fecha_evento),
    
    FOREIGN KEY (nombre_grupo)
        REFERENCES grupo_musical(nombre)
        ON DELETE CASCADE ON UPDATE CASCADE,

    FOREIGN KEY (nombre_municipio)
        REFERENCES municipio(nombre)
        ON DELETE CASCADE ON UPDATE CASCADE
);

CREATE TABLE peña(
    nombre VARCHAR(50) PRIMARY KEY,
    numero_socios INT NOT NULL,
    año_formacion YEAR NOT NULL DEFAULT (CURRENT_DATE),
    nombre_municipio VARCHAR(50) NOT NULL,
    
    FOREIGN KEY (nombre_municipio)
        REFERENCES municipio(nombre)
        ON DELETE CASCADE ON UPDATE CASCADE
);