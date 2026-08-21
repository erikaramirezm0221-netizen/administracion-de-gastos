-- Active: 1786667002701@@127.0.0.1@3306@registro
-- 1. Crear Tabla de Categorías
create database registro

use registro

CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    descripcion VARCHAR(255),
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_categorias_tipo
        CHECK (tipo IN ('Ingreso', 'Gasto', 'Ambos'))
);


-- 2. Crear Tabla de Transacciones (Movimientos)
CREATE TABLE transacciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    categoria_id INT NOT NULL,
    tipo_movimiento VARCHAR(20) NOT NULL,
    monto DECIMAL(12, 2) NOT NULL,
    descripcion VARCHAR(255),
    fecha_transaccion DATE NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_transacciones_tipo
        CHECK (tipo_movimiento IN ('Ingreso', 'Gasto')),

    CONSTRAINT fk_transacciones_categoria
        FOREIGN KEY (categoria_id)
        REFERENCES categorias(id)
        ON DELETE NO ACTION
        ON UPDATE CASCADE
);


-- 3. Insertar categorías
INSERT INTO categorias (nombre, tipo) VALUES
('Alimentación', 'Gasto'),
('Transporte', 'Gasto'),
('Vivienda', 'Gasto'),
('Salud', 'Gasto'),
('Educación', 'Gasto'),
('Entretenimiento', 'Gasto'),
('Salario', 'Ingreso'),
('Inversiones', 'Ambos'),
('Otros', 'Ambos');
