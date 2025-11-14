CREATE TABLE clientes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100),
    direccion VARCHAR(200),
    telefono VARCHAR(20)
);

CREATE TABLE pedidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id INT,
    fecha DATE,
    total DECIMAL(10,2),
    FOREIGN KEY (cliente_id) REFERENCES clientes(id) ON DELETE CASCADE
);

-- ----------------------------------------
-- INSERTAR 5 CLIENTES
-- ----------------------------------------

INSERT INTO clientes (nombre, direccion, telefono) VALUES
('Juan Pérez', 'Calle 1 #123', '987654321'),
('María Gómez', 'Av. Central #456', '912345678'),
('Carlos Ruiz', 'Pasaje Norte #12', '923456789'),
('Ana Torres', 'Ruta 5 Sur km 10', '934567890'),
('Lucía Vidal', 'Calle Lago #89', '945678901');

-- ----------------------------------------
-- INSERTAR 10 PEDIDOS (asignados a distintos clientes)
-- ----------------------------------------

INSERT INTO pedidos (cliente_id, fecha, total) VALUES
(1, '2024-11-01', 25000),
(1, '2024-11-03', 18000),
(2, '2024-11-02', 32000),
(2, '2024-11-07', 15000),
(3, '2024-11-05', 42000),
(4, '2024-11-01', 21000),
(4, '2024-11-03', 17000),
(4, '2024-11-10', 38000),
(5, '2024-11-04', 16000),
(5, '2024-11-09', 29000);

-- ----------------------------------------
-- 1. PROYECTAR TODOS LOS CLIENTES Y SUS PEDIDOS
-- ----------------------------------------

SELECT c.id, c.nombre, c.direccion, c.telefono,
       p.id AS pedido_id, p.fecha, p.total
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id;

-- ----------------------------------------
-- 2. PROYECTAR PEDIDOS DE UN CLIENTE ESPECÍFICO (ejemplo cliente_id = 3)
-- ----------------------------------------

SELECT * 
FROM pedidos
WHERE cliente_id = 3;

-- ----------------------------------------
-- 3. TOTAL DE PEDIDOS POR CLIENTE
-- ----------------------------------------

SELECT c.id, c.nombre, SUM(p.total) AS total_comprado
FROM clientes c
JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nombre;

-- ----------------------------------------
-- 4. ACTUALIZAR DIRECCIÓN DE UN CLIENTE (ejemplo id = 2)
-- ----------------------------------------

UPDATE clientes
SET direccion = 'Nueva Dirección Actualizada 999'
WHERE id = 2;

-- ----------------------------------------
-- 5. ELIMINAR CLIENTE Y SUS PEDIDOS (ejemplo id = 5)
--     ON DELETE CASCADE se encarga de eliminar pedidos
-- ----------------------------------------

DELETE FROM clientes
WHERE id = 5;

-- ----------------------------------------
-- 6. PROYECTAR LOS 3 CLIENTES CON MÁS PEDIDOS
-- ----------------------------------------

SELECT c.id, c.nombre, COUNT(p.id) AS numero_pedidos
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id
GROUP BY c.id, c.nombre
ORDER BY numero_pedidos DESC
LIMIT 3;
