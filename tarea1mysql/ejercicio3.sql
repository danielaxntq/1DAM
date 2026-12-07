CREATE DATABASE IF NOT EXISTS actividad1 CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
USE actividad1;

CREATE TABLE Pleito (
    cod_pleito INT,
    resultado ENUM ('culpable', 'inocente', 'sobreseído'),
    CONSTRAINT pk_pleito PRIMARY KEY (cod_pleito)
);

CREATE TABLE Recurso (
    cod_rec INT,
    fecha DATE,
    cod_pleito INT,
    CONSTRAINT rec_cod_fk FOREIGN KEY (cod_pleito) REFERENCES Pleito(cod_pleito) ON DELETE CASCADE,
    CONSTRAINT rec_pk PRIMARY KEY (cod_pleito, cod_rec)
);
