CREATE TABLE socio(
    número_socio INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(40) NOT NULL,
    direccion VARCHAR(50) NOT NULL,
    teléfono CHAR(9) NOT NULL UNIQUE,
    edad INT CHECK(edad>=18) NOT NULL
);

CREATE TABLE archivador(
    num_serie INT AUTO_INCREMENT PRIMARY KEY,
    estantería INT NOT NULL,
    ubicación VARCHAR(50) NOT NULL,
    fecha_compra DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE películas(
    título VARCHAR(50) NOT NULL,
    director VARCHAR(50) NOT NULL,
    año YEAR NOT NULL,

    PRIMARY KEY (título, director, año),
    género VARCHAR(50) NOT NULL,
    num_serie INT NOT NULL,

    FOREIGN KEY (num_serie)
    REFERENCES archivador(num_serie)
    ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE sacar(


    número_socio INT,
    FOREIGN KEY (número_socio)
    REFERENCES socio(número_socio)
    ON DELETE CASCADE ON UPDATE CASCADE,

    título VARCHAR(50),
    director VARCHAR(50),
    año YEAR,
    FOREIGN KEY (título, director, año)
    REFERENCES películas(título, director, año)
    ON DELETE CASCADE ON UPDATE CASCADE,

    PRIMARY KEY(número_socio, título, director, año, fecha),

    fecha DATE NOT NULL DEFAULT CURRENT_DATE
);