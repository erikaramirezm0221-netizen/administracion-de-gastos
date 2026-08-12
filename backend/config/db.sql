-- ==========================================
-- BASE DE DATOS: ADMINISTRACION DE GASTOS
-- Motor: MySQL
-- ==========================================

CREATE DATABASE IF NOT EXISTS administracion_gastos;

USE administracion_gastos;


-- ==========================================
-- 1. TABLA DE CATEGORIAS
-- ==========================================

CREATE TABLE categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    tipo VARCHAR(20) NOT NULL,
    descripcion VARCHAR(255),
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_categoria_tipo
        CHECK (tipo IN ('Ingreso', 'Gasto', 'Ambos'))
);


-- ==========================================
-- 2. TABLA DE TRANSACCIONES
-- ==========================================

CREATE TABLE transacciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    categoria_id INT NOT NULL,
    tipo_movimiento VARCHAR(20) NOT NULL,
    monto DECIMAL(12,2) NOT NULL,
    descripcion VARCHAR(255),
    fecha_transaccion DATE NOT NULL,
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_tipo_movimiento
        CHECK (tipo_movimiento IN ('Ingreso', 'Gasto')),

    CONSTRAINT fk_transacciones_categoria
        FOREIGN KEY (categoria_id)
        REFERENCES categorias(id)
        ON DELETE NO ACTION
        ON UPDATE CASCADE
);


-- ==========================================
-- 3. INSERTAR CATEGORIAS
-- ==========================================

INSERT INTO categorias (nombre, tipo, descripcion) VALUES
('Alimentación', 'Gasto', 'Gastos relacionados con alimentación'),
('Transporte', 'Gasto', 'Gastos relacionados con transporte'),
('Vivienda', 'Gasto', 'Gastos relacionados con vivienda'),
('Salud', 'Gasto', 'Gastos médicos y de salud'),
('Educación', 'Gasto', 'Gastos relacionados con educación'),
('Entretenimiento', 'Gasto', 'Gastos de entretenimiento'),
('Salario', 'Ingreso', 'Ingresos provenientes del salario'),
('Inversiones', 'Ambos', 'Ingresos o gastos relacionados con inversiones'),
('Otros', 'Ambos', 'Otros tipos de movimientos');


-- ==========================================
-- 4. INSERTAR TRANSACCIONES
-- ==========================================

INSERT INTO transacciones
(categoria_id, tipo_movimiento, monto, descripcion, fecha_transaccion)
VALUES
(1, 'Gasto', 25000.00, 'Almuerzo', '2026-08-01'),
(2, 'Gasto', 15000.00, 'Transporte al trabajo', '2026-08-02'),
(3, 'Gasto', 350000.00, 'Pago de arriendo', '2026-08-03'),
(4, 'Gasto', 60000.00, 'Consulta médica', '2026-08-04'),
(5, 'Gasto', 80000.00, 'Compra de libros', '2026-08-05'),
(6, 'Gasto', 45000.00, 'Entrada al cine', '2026-08-06'),
(7, 'Ingreso', 2500000.00, 'Pago de salario', '2026-08-07'),
(8, 'Ingreso', 300000.00, 'Rendimiento de inversión', '2026-08-08'),
(9, 'Gasto', 30000.00, 'Compra varios', '2026-08-09'),
(1, 'Gasto', 40000.00, 'Cena', '2026-08-10');