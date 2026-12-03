
#Ejercicio 1
CREATE OR REPLACE USER usuario1@usuario IDENTIFIED BY 'contraseña1234';
CREATE OR REPLACE USER usuario2@usuario IDENTIFIED BY 'contraseña1111';

#Ejercicio 2
GRANT ALTER ON test.* TO usuario2;

#Ejercicio 3 * para TODAS LAS TABLAS
CREATE ROLE Consulta;
GRANT SELECT ON *.* TO Consulta;

#Ejercicio 4
CREATE ROLE Desarrollador;
GRANT INSERT, UPDATE, DELETE, CREATE, REFERENCES ON test.* TO Desarrollador;

#Ejercicio 5

CREATE ROLE Admin;

GRANT DROP, DELETE, CREATE ON test.* WITH GRANT OPTION;

#Ejercicio 6

GRANT Consulta TO usuario1@usuario;
GRANT Desarrollador TO usuario2@usuario;
GRANT Administrador TO usuario2@usuario;


#Ejercicio 7

ALTER USER usuario1@usuario IDENTIFIED 'Xx_usuario1_xX'
    PASSWORD EXPIRE INTERVAL 20 DAY;

#Ejercicio 8

ALTER USER usuario2@usuario WITH
    MAX_USER_CONNECTIONS 4
    MAX_UPDATES_PER_HOUR 35;

#Ejercicio 9
DROP USER usuario1@usuario;


#Ejercicio 10
REVOKE ALTER ON test.* FROM usuario2@usuario;