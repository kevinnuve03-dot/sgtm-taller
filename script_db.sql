-- Crear la base de datos si no existe
CREATE DATABASE IF NOT EXISTS taller_motos;
USE taller_motos;

-- 1. Tabla de Clientes
CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    telefono VARCHAR(20) DEFAULT NULL,
    email VARCHAR(150) DEFAULT NULL
);

-- 2. Tabla de Motocicletas
CREATE TABLE motocicletas (
    id_moto INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    vin VARCHAR(50) DEFAULT NULL,
    placas VARCHAR(20) NOT NULL,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    color VARCHAR(30) DEFAULT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE CASCADE
);

-- 3. Tabla de Recepciones (Órdenes de Trabajo)
CREATE TABLE recepciones (
    id_recepcion INT AUTO_INCREMENT PRIMARY KEY,
    id_moto INT NOT NULL,
    fecha_entrada DATETIME DEFAULT CURRENT_TIMESTAMP,
    motivo_ingreso TEXT NOT NULL,
    kilometraje_entrada VARCHAR(50) DEFAULT NULL,
    estado_unidad VARCHAR(50) DEFAULT 'Pendiente',
    FOREIGN KEY (id_moto) REFERENCES motocicletas(id_moto) ON DELETE CASCADE
);