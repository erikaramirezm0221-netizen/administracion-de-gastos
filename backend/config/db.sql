-- 1. Crear Tabla de Categorías
CREATE TABLE categorias (
    id INT IDENTITY(1,1) PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    tipo VARCHAR(20) NOT NULL CHECK (tipo IN ('Ingreso', 'Gasto', 'Ambos')),
    descripcion VARCHAR(255),
    fecha_creacion DATETIME DEFAULT GETDATE()
);

-- 2. Crear Tabla de Transacciones (Movimientos)
CREATE TABLE transacciones (
    id INT IDENTITY(1,1) PRIMARY KEY,
    categoria_id INT NOT NULL,
    tipo_movimiento VARCHAR(20) NOT NULL CHECK (tipo_movimiento IN ('Ingreso', 'Gasto')),
    monto DECIMAL(12, 2) NOT NULL,
    descripcion VARCHAR(255),
    fecha_transaccion DATE NOT NULL,
    fecha_creacion DATETIME DEFAULT GETDATE(),
    -- Relación con categorías
    CONSTRAINT fk_transacciones_categoria 
        FOREIGN KEY (categoria_id) 
        REFERENCES categorias(id) 
        ON DELETE NO ACTION 
        ON UPDATE CASCADE
);

-- 3. Insertar exactamente tus categorías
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