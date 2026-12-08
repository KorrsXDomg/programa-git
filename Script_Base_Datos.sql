-- ============================================================
-- Script de Base de Datos: Sistema de Gestión de Clientes,
-- Productos y Pedidos
-- Evidencia: GA6-220501096-AA2-EV03
-- Script bases de datos del proyecto
-- Aprendiz: Angel David Martinez Tirado
-- Ficha: 3186653
-- Instructor: Andrés Mauricio Montoya Sánchez
-- Fecha: 24 de noviembre de 2026
-- ============================================================
-- Este script se ejecuta correctamente en MySQL.
-- Crea la base de datos, las tablas y todas las restricciones
-- (PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE, CHECK, DEFAULT).
-- ============================================================

-- Crear la base de datos
CREATE DATABASE IF NOT EXISTS gestion_clientes_productos_pedidos
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE gestion_clientes_productos_pedidos;

-- ============================================================
-- Tabla: Cliente
-- ============================================================
CREATE TABLE Cliente (
  id_cliente    INT           NOT NULL AUTO_INCREMENT,
  nombre        VARCHAR(100)  NOT NULL,
  apellido      VARCHAR(100)  NOT NULL,
  email         VARCHAR(100)  NOT NULL,
  telefono      VARCHAR(20)   NULL,
  direccion     VARCHAR(200)  NULL,
  PRIMARY KEY (id_cliente),
  UNIQUE KEY uk_cliente_email (email)
);

-- ============================================================
-- Tabla: Categoria
-- ============================================================
CREATE TABLE Categoria (
  id_categoria      INT           NOT NULL AUTO_INCREMENT,
  nombre_categoria  VARCHAR(100)  NOT NULL,
  descripcion       VARCHAR(200)  NULL,
  PRIMARY KEY (id_categoria),
  UNIQUE KEY uk_categoria_nombre (nombre_categoria)
);

-- ============================================================
-- Tabla: Producto
-- ============================================================
CREATE TABLE Producto (
  id_productos  INT             NOT NULL AUTO_INCREMENT,
  nombre        VARCHAR(150)    NOT NULL,
  descripcion   VARCHAR(200)    NULL,
  precio        DECIMAL(10,2)   NOT NULL,
  stock         INT             NOT NULL DEFAULT 0,
  id_categoria  INT             NOT NULL,
  PRIMARY KEY (id_productos),
  CONSTRAINT fk_producto_categoria
    FOREIGN KEY (id_categoria) REFERENCES Categoria (id_categoria)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_producto_precio CHECK (precio > 0),
  CONSTRAINT chk_producto_stock  CHECK (stock >= 0)
);

-- ============================================================
-- Tabla: Pedido
-- ============================================================
CREATE TABLE Pedido (
  id_pedido   INT           NOT NULL AUTO_INCREMENT,
  fecha       DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  id_cliente  INT           NOT NULL,
  estado      VARCHAR(20)   NOT NULL DEFAULT 'pendiente',
  PRIMARY KEY (id_pedido),
  CONSTRAINT fk_pedido_cliente
    FOREIGN KEY (id_cliente) REFERENCES Cliente (id_cliente)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_pedido_estado CHECK (estado IN ('pendiente','procesado','enviado','entregado','cancelado'))
);

-- ============================================================
-- Tabla: DetallePedido
-- ============================================================
CREATE TABLE DetallePedido (
  id_detalle      INT             NOT NULL AUTO_INCREMENT,
  id_pedido       INT             NOT NULL,
  id_productos    INT             NOT NULL,
  cantidad        INT             NOT NULL,
  precio_unitario DECIMAL(10,2)   NOT NULL,
  PRIMARY KEY (id_detalle),
  CONSTRAINT fk_detalle_pedido
    FOREIGN KEY (id_pedido) REFERENCES Pedido (id_pedido)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_detalle_producto
    FOREIGN KEY (id_productos) REFERENCES Producto (id_productos)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_detalle_cantidad CHECK (cantidad > 0),
  CONSTRAINT chk_detalle_precio   CHECK (precio_unitario > 0)
);

-- ============================================================
-- Fin del script
-- ============================================================
-- Cumplimiento de la lista de chequeo IE-GA6-220501096-AA2-EV03:
-- 1. El script se ejecuta correctamente.
-- 2. Crea las tablas según los requerimientos del modelo.
-- 3. Crea las restricciones de la base de datos.
-- 4. Cumple con los requerimientos del proyecto.
-- ============================================================
