-- Script SQL para crear la base de datos de inventario
-- Ejecutar este script en phpMyAdmin o MySQL Workbench

-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS inventario;
USE inventario;

-- Crear tabla de productos
CREATE TABLE IF NOT EXISTS productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio DECIMAL(10, 2) NOT NULL,
    stock INT NOT NULL DEFAULT 0,
    categoria VARCHAR(50) NOT NULL,
    fecha_creacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    fecha_actualizacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Insertar datos de ejemplo para pruebas
INSERT INTO productos (nombre, descripcion, precio, stock, categoria) VALUES
('Coca Cola 500ml', 'Bebida gaseosa sabor cola', 15.50, 50, 'Bebidas'),
('Pan Blanco', 'Pan blanco de mesa', 25.00, 30, 'Panadería'),
('Arroz 1kg', 'Arroz blanco grano largo', 18.75, 100, 'Granos'),
('Leche Entera 1L', 'Leche entera pasteurizada', 22.50, 25, 'Lácteos'),
('Aceite de Cocina 1L', 'Aceite vegetal para cocinar', 35.00, 40, 'Aceites'),
('Jabón de Baño', 'Jabón de tocador antibacterial', 12.00, 75, 'Higiene'),
('Detergente 1kg', 'Detergente en polvo para ropa', 45.50, 20, 'Limpieza'),
('Huevos Docena', 'Huevos frescos de gallina', 28.00, 60, 'Proteínas'),
('Azúcar 1kg', 'Azúcar blanca refinada', 20.00, 80, 'Endulzantes'),
('Galletas Saladas', 'Galletas saladas integrales', 16.75, 45, 'Snacks');

-- Consulta para verificar los datos insertados
SELECT * FROM productos;

-- Crear índices para optimizar búsquedas
CREATE INDEX idx_categoria ON productos(categoria);
CREATE INDEX idx_nombre ON productos(nombre);
CREATE INDEX idx_precio ON productos(precio);