CREATE DATABASE IF NOT EXISTS actividad1 CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
USE actividad1;

CREATE TABLE pais (
    nombre_p VARCHAR(30),
    bandera VARCHAR(70),
    renta DOUBLE,
    CONSTRAINT pk_pais PRIMARY KEY (nombre_p)
);

CREATE TABLE ciudad (
    nombre_c VARCHAR(40),
    habitantes INT,
    nombre_p VARCHAR(30),
    CONSTRAINT ciu_nomp_fk FOREIGN KEY (nombre_p) REFERENCES pais(nombre_p) ON DELETE CASCADE,
    CONSTRAINT ciu_pk PRIMARY KEY (nombre_p, nombre_c)
);