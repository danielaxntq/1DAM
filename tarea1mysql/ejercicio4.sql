CREATE DATABASE IF NOT EXISTS actividad1 CHARACTER SET utf8mb4 COLLATE utf8mb4_spanish_ci;
USE actividad1;

CREATE TABLE Empleado (
    cod_emp INT,
    telf VARCHAR(9),
    CONSTRAINT pk_emp PRIMARY KEY (cod_emp)
);

CREATE TABLE Cliente (
    dni VARCHAR(9),
    nombre VARCHAR(30),
    apellidos VARCHAR(60),
    CONSTRAINT pk_dni_cli PRIMARY KEY (dni)
);

CREATE TABLE Coche (
    n_bastidor VARCHAR(17),
    marca VARCHAR(20),
    modelo VARCHAR(15),
    color ENUM ('rojo', 'blanco', 'azul', 'negro', 'plata', 'gris', 'amarillo', 'verde'),
    matricula VARCHAR(7),
    CONSTRAINT mat_uni UNIQUE (matricula),
    CONSTRAINT coche_pk PRIMARY KEY (n_bastidor)
);

CREATE TABLE Venta (
    cod_emp INT NOT NULL,
    dni VARCHAR(9),
    n_bastidor VARCHAR(17),
    fecha DATE NOT NULL,
    precio INT NOT NULL,
    CONSTRAINT emp_cod_fk FOREIGN KEY (cod_emp) REFERENCES Empleado(cod_emp) ON DELETE CASCADE,
    CONSTRAINT cli_dni_fk FOREIGN KEY (dni) REFERENCES Cliente(dni) ON DELETE CASCADE,
    CONSTRAINT coche_bas_fk FOREIGN KEY (n_bastidor) REFERENCES Coche(n_bastidor) ON DELETE CASCADE,
    CONSTRAINT ven_pk PRIMARY KEY (n_bastidor, dni)
);

ALTER TABLE Venta
ADD CONSTRAINT ven_pre_ck CHECK (precio > 0);
   
