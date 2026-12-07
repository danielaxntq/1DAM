CREATE DATABASE IF NOT EXISTS actividad1 CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
USE actividad1;
CREATE TABLE peliculas (
    cod_pel INT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    director VARCHAR(50),
    fecha DATE,
    genero ENUM ('suspense', 'acción', 'terror', 'comedia', 'drama', 'cienciafic'),
    visionada VARCHAR(2),
    CONSTRAINT pel_cod_min CHECK (cod_pel > 0),
    CONSTRAINT si_no CHECK (visionada IN ('si', 'no'))
);
