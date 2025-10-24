-- =========================================================
-- Librería Online (Latam)
-- Alumno: Aaron Salvatierra Rojas
-- =========================================================
DROP DATABASE IF EXISTS libreria_online;
CREATE DATABASE libreria_online;

USE libreria_online; -- Por si no se selecciono =)

-- Tabla Autor
CREATE TABLE autor (
  id_autor INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  nacionalidad VARCHAR(100)
);

-- Tabla Libro
CREATE TABLE libro (
  id_libro INT AUTO_INCREMENT PRIMARY KEY,
  titulo VARCHAR(200) NOT NULL,
  precio DECIMAL(10,2),
  id_autor INT,
  FOREIGN KEY (id_autor) REFERENCES autor(id_autor)
);

-- Tabla Cliente
CREATE TABLE cliente (
  id_cliente INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE,
  telefono VARCHAR(50)
);

-- Tabla Pedido
CREATE TABLE pedido (
  id_pedido INT AUTO_INCREMENT PRIMARY KEY,
  fecha DATE NOT NULL,
  id_cliente INT,
  FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

-- Tabla Detalle Pedido
CREATE TABLE detalle_Pedido (
  id_detalle INT AUTO_INCREMENT PRIMARY KEY,
  id_pedido INT,
  id_libro INT,
  cantidad INT,
  total DECIMAL (10,2) NOT NULL,
  FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
  FOREIGN KEY (id_libro) REFERENCES libro(id_libro)
);

-- Tablas nuevas! --
CREATE TABLE stock(
  id_stock INT AUTO_INCREMENT PRIMARY KEY,
  id_libro INT,
  cantidad_stock INT DEFAULT 0,
  fecha_actualizacion DATETIME DEFAULT CURRENT_TIMESTAMP,
   FOREIGN KEY (id_libro) REFERENCES libro(id_libro)
);

CREATE TABLE historial_stock (
    id_historial INT AUTO_INCREMENT PRIMARY KEY,
    id_libro INT NOT NULL,
    tipo_movimiento ENUM('VENTA', 'ENTRADA', 'AJUSTE') NOT NULL,
    cantidad INT NOT NULL,
    fecha_movimiento DATETIME NOT NULL DEFAULT NOW(),
    observacion VARCHAR(255),
    FOREIGN KEY (id_libro) REFERENCES libro(id_libro)
);

CREATE TABLE historial_precio_libro (
    id_historial_p INT AUTO_INCREMENT PRIMARY KEY,
    id_libro INT NOT NULL,
    precio_anterior DECIMAL(10,2),
    precio_nuevo DECIMAL(10,2),
    fecha_cambio DATETIME DEFAULT NOW(),
    FOREIGN KEY (id_libro) REFERENCES libro(id_libro)
);

-- ALTER TABLE detalle_pedido ADD COLUMN total INT NOT NULL; (no usar, directamente lo añadi a la tabla)

-- ==================================================
-- ------------- INSERCIÓN DE DATOS------------------
-- --------------  MENDIANTE CSV  -------------------
-- ==================================================
-- 1. autor.csv -> autor
-- 2. libro.csv -> libro
-- 3. stock.csv -> stock
-- 4. cliente.csv -> cliente
-- 5. pedido.csv -> pedido
-- 6. detalle_pedido.csv -> detalle_pedido
-- ==================================================
-- ------------- VISTAS -----------------------------
-- ==================================================
-- vw pedidos completos

CREATE VIEW vw_vista_pedidos_completos AS
SELECT 
    p.id_pedido,
    p.fecha,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    l.titulo AS libro,
    d.cantidad,
    d.total
FROM pedido p
JOIN cliente c ON p.id_cliente = c.id_cliente
JOIN detalle_pedido d ON p.id_pedido = d.id_pedido
JOIN libro l ON d.id_libro = l.id_libro
ORDER BY p.id_pedido;

 -- SELECT * FROM vw_vista_pedidos_completos;


-- vw Resumen de ventas
CREATE VIEW vw_resumen_ventas AS
SELECT 
    c.nombre AS cliente,
    c.apellido,
    COUNT(DISTINCT p.id_pedido) AS cantidad_pedidos,
    SUM(d.total) AS total_gastado
FROM cliente c
JOIN pedido p ON c.id_cliente = p.id_cliente
JOIN detalle_pedido d ON p.id_pedido = d.id_pedido
GROUP BY c.id_cliente
ORDER BY total_gastado DESC;

 -- SELECT * FROM vw_resumen_ventas;

-- vw libros mas vendidos
CREATE VIEW vw_libros_mas_vendidos AS
SELECT 
    l.titulo,
    a.nombre AS autor,
    SUM(d.cantidad) AS unidades_vendidas,
    SUM(d.total) AS total_recaudado
FROM detalle_pedido d
JOIN libro l ON d.id_libro = l.id_libro
JOIN autor a ON l.id_autor = a.id_autor
GROUP BY l.id_libro
ORDER BY unidades_vendidas DESC;

-- SELECT * FROM vw_libros_mas_vendidos;

-- Frecuencia de compra de clientes
CREATE OR REPLACE VIEW vw_frecuencia_compras AS
SELECT 
    c.id_cliente,
    CONCAT(c.nombre, ' ', c.apellido) AS cliente,
    COUNT(DISTINCT p.id_pedido) AS total_pedidos,
    MIN(p.fecha) AS primera_compra,
    MAX(p.fecha) AS ultima_compra,
    DATEDIFF(MAX(p.fecha), MIN(p.fecha)) AS dias_entre_primera_y_ultima,
    ROUND(
        DATEDIFF(MAX(p.fecha), MIN(p.fecha)) / NULLIF(COUNT(DISTINCT p.id_pedido) - 1, 0),
        1
    ) AS promedio_dias_entre_pedidos
FROM cliente c
JOIN pedido p ON c.id_cliente = p.id_cliente
JOIN detalle_pedido dp ON p.id_pedido = dp.id_pedido
GROUP BY c.id_cliente, c.nombre, c.apellido
ORDER BY promedio_dias_entre_pedidos ASC;


 -- SELECT * FROM vw_frecuencia_compras;

-- 	Ventas mes a mes  

CREATE OR REPLACE VIEW vw_ventas_mensuales AS
SELECT 
    YEAR(p.fecha) AS anio,
    MONTH(p.fecha) AS mes,
    DATE_FORMAT(p.fecha, '%M %Y') AS periodo,
    COUNT(DISTINCT p.id_pedido) AS cantidad_pedidos,
    SUM(dp.cantidad) AS unidades_vendidas,
    SUM(dp.total) AS total_recaudado
FROM pedido p
JOIN detalle_pedido dp ON p.id_pedido = dp.id_pedido
GROUP BY YEAR(p.fecha), MONTH(p.fecha), DATE_FORMAT(p.fecha, '%M %Y')
ORDER BY anio DESC, mes DESC;

-- SELECT * FROM vw_ventas_mensuales;

-- ==================================================
-- ------------- FUNCIONES --------------------------
-- ==================================================

-- Revisar stock de un libro en particular
DELIMITER $$

CREATE FUNCTION f_obtener_stock(p_id_libro INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE cantidad INT;
    SELECT cantidad_stock INTO cantidad
    FROM stock s
    WHERE s.id_libro = p_id_libro;
    
    RETURN cantidad;
END$$

DELIMITER ;

-- SELECT f_obtener_stock(2) AS stock;

-- Funcion para llevar un conteo de todas las unidades de libros
DELIMITER $$

CREATE FUNCTION total_Libros_disponibles()
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total INT;
    SELECT SUM(cantidad_stock) INTO total
    FROM stock;
    RETURN total;
END$$

DELIMITER ;
-- SELECT total_Libros_disponibles() AS total_libros;
-- ==================================================
-- ------------- PROCEDIMIENTOS ---------------------
-- ==================================================

DELIMITER $$

CREATE PROCEDURE sp_registrar_venta(
    IN p_id_cliente INT,  -- 4 tomas
    IN p_id_libro INT,    -- 2 aleph
    IN p_cantidad INT     -- 4 unidades
)
BEGIN
    DECLARE stock_actual INT;
    DECLARE id_pedido_actual INT;

    -- Obtener stock actual del libro
    SELECT cantidad_stock INTO stock_actual
    FROM stock 
    WHERE id_libro = p_id_libro;

    -- Verificar si hay suficiente stock
    IF stock_actual >= p_cantidad THEN

        INSERT INTO pedido(id_cliente, fecha)
        VALUES (p_id_cliente, NOW());
        
        -- Obtengo ID del pedido recién creado
        SET id_pedido_actual = LAST_INSERT_ID();

        -- Inserto detalle del pedido
        INSERT INTO detalle_pedido(id_pedido, id_libro, cantidad, total)
        VALUES (
            id_pedido_actual,
            p_id_libro,
            p_cantidad,
            (p_cantidad * (SELECT l.precio FROM libro l WHERE l.id_libro = p_id_libro))
        );

        -- Actualizo stock
        UPDATE stock
        SET cantidad_stock = cantidad_stock - p_cantidad,
            fecha_actualizacion = NOW()
        WHERE id_libro = p_id_libro;
        

    ELSE
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No hay suficiente stock para realizar la venta';
    END IF;
END$$

DELIMITER ;


-- CALL sp_registrar_venta(4, 1, 10);

-- SELECT * FROM pedido ORDER BY id_pedido DESC;
-- SELECT * FROM detalle_pedido ORDER BY id_detalle DESC;
-- SELECT * FROM stock WHERE id_libro = 1;
-- SELECT * FROM historial_stock;

DELIMITER $$

CREATE PROCEDURE sp_ingresar_stock(
    IN p_id_libro INT,
    IN p_cantidad INT
)
BEGIN
    DECLARE v_stock_actual INT;

    -- Verifico si el libro existe en stock
    SELECT cantidad_stock INTO v_stock_actual
    FROM stock
    WHERE id_libro = p_id_libro;

    -- Si no existe registro, mostrar error
    IF v_stock_actual IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El libro no tiene registro en stock';
    ELSE
        -- Actualizar stock sumando la cantidad
        UPDATE stock
        SET cantidad_stock = cantidad_stock + p_cantidad,
            fecha_actualizacion = NOW()
        WHERE id_libro = p_id_libro;
    END IF;
END$$

DELIMITER ;

-- CALL sp_ingresar_stock(21, 10);

-- SELECT * FROM stock WHERE id_libro = 1;
-- SELECT * FROM historial_stock;


-- Ingresar libros nuevos de autores ya existentes, para agregar stock usar el SP de arriba =)

DELIMITER $$

CREATE PROCEDURE sp_agregar_libro(
    IN p_titulo VARCHAR(200),
    IN p_precio DECIMAL(10,2),
    IN p_id_autor INT
)
BEGIN
    IF EXISTS (SELECT 1 FROM autor WHERE id_autor = p_id_autor) THEN
        INSERT INTO libro(titulo, precio, id_autor)
        VALUES (p_titulo, p_precio, p_id_autor);
        
        INSERT INTO stock(id_libro, cantidad_stock)
        VALUES (LAST_INSERT_ID(), 0);
        
    ELSE
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'El autor no existe. No se puede agregar el libro.';
    END IF;
END$$

DELIMITER ;

-- CALL sp_agregar_libro('Poesia completa', 18300.00, 7);


DELIMITER $$

CREATE PROCEDURE sp_actualizar_precio_libro(
    IN p_id_libro INT,
    IN p_nuevo_precio DECIMAL(10,2)
)
BEGIN
    UPDATE libro
    SET precio = p_nuevo_precio
    WHERE id_libro = p_id_libro;
END$$

DELIMITER ;

-- CALL sp_actualizar_precio_libro(2,20000);

-- ==================================================
-- ------------- TRIGGERS ---------------------------
-- ==================================================
-- Para actualizar precio

DELIMITER $$

CREATE TRIGGER tr_historial_precio_libro
AFTER UPDATE ON libro
FOR EACH ROW
BEGIN
    IF OLD.precio <> NEW.precio THEN
        INSERT INTO historial_precio_libro (
            id_libro,
            precio_anterior,
            precio_nuevo,
            fecha_cambio
        )
        VALUES (
            NEW.id_libro,
            OLD.precio,
            NEW.precio,
            NOW()
        );
    END IF;
END$$

DELIMITER ;

 -- UPDATE libro
 -- SET precio = 12000 -- Muito barato
 -- WHERE id_libro = 2;
 
-- SELECT * FROM libro WHERE id_libro = 2;
-- SELECT * FROM historial_precio_libro;

-- Automatizar entradas y salidas.
DELIMITER $$

CREATE TRIGGER tr_historial_stock
AFTER UPDATE ON stock
FOR EACH ROW
BEGIN
    DECLARE v_cambio INT;
    
    SET v_cambio = NEW.cantidad_stock - OLD.cantidad_stock;
    
    IF v_cambio != 0 THEN
        INSERT INTO historial_stock (
            id_libro,
            tipo_movimiento,
            cantidad,
            fecha_movimiento,
            observacion
        )
        VALUES (
            NEW.id_libro,
            IF(v_cambio > 0, 'ENTRADA', 'VENTA'),
            ABS(v_cambio),
            NOW(),
            IF(v_cambio > 0, 'Ingreso de stock', 'Venta realizada')
        );
    END IF;
END$$

DELIMITER ;

-- Prevenir stock negativo
DELIMITER $$

CREATE TRIGGER tr_prevenir_stock_negativo
BEFORE UPDATE ON stock
FOR EACH ROW
BEGIN
    IF NEW.cantidad_stock < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede dejar stock negativo';
    END IF;
END$$

DELIMITER ;

-- UPDATE stock SET cantidad_stock = -10 WHERE id_libro = 1;



