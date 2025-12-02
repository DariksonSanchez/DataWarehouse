
INSERT INTO Dim_Cliente (nombre, pais, edad, tipo_cliente)
VALUES 
('Ana Pérez', 'República Dominicana', 28, 'Frecuente'),
('Luis Gómez', 'México', 35, 'Ocasional'),
('María Torres', 'Colombia', 42, 'Nuevo');

INSERT INTO Dim_Fecha (id_fecha, fecha, anio, mes, trimestre, dia)
VALUES 
(1, '2025-11-01', 2025, 11, 4, 1),
(2, '2025-11-02', 2025, 11, 4, 2),
(3, '2025-11-03', 2025, 11, 4, 3);

INSERT INTO Dim_Fuente (tipo_fuente, descripcion)
VALUES 
('Web', 'Opiniones desde la página oficial'),
('Redes Sociales', 'Comentarios en Instagram y Facebook'),
('Encuesta', 'Formulario enviado por correo');

INSERT INTO Dim_Producto (nombre_producto, categoria, precio)
VALUES 
('Laptop X200', 'Electrónica', 850.00),
('Smartphone Z10', 'Electrónica', 650.00),
('Auriculares Pro', 'Accesorios', 120.00);

INSERT INTO Hechos_Opiniones (id_producto, id_cliente, id_fuente, id_fecha, sentimiento, puntuacion, cantidad_comentarios)
VALUES
(1, 1, 1, 1, 'Positivo', 5, 12),
(2, 2, 2, 2, 'Negativo', 2, 4),
(3, 3, 3, 3, 'Neutral', 3, 7);

-- Verifica que se insertaron los datos
SELECT * FROM Hechos_Opiniones;

-- Conteo total
SELECT COUNT(*) AS TotalOpiniones FROM Hechos_Opiniones;

-- Validación de claves foráneas
SELECT h.*
FROM Hechos_Opiniones h
LEFT JOIN Dim_Cliente c ON h.id_cliente = c.id_cliente
LEFT JOIN Dim_Producto p ON h.id_producto = p.id_producto
LEFT JOIN Dim_Fuente f ON h.id_fuente = f.id_fuente
LEFT JOIN Dim_Fecha d ON h.id_fecha = d.id_fecha
WHERE c.id_cliente IS NULL OR p.id_producto IS NULL OR f.id_fuente IS NULL OR d.id_fecha IS NULL;

SELECT COUNT(*) AS TotalOpiniones FROM Hechos_Opiniones;

SELECT h.*
FROM Hechos_Opiniones h
LEFT JOIN Dim_Cliente c ON h.id_cliente = c.id_cliente
LEFT JOIN Dim_Producto p ON h.id_producto = p.id_producto
LEFT JOIN Dim_Fuente f ON h.id_fuente = f.id_fuente
LEFT JOIN Dim_Fecha d ON h.id_fecha = d.id_fecha
WHERE c.id_cliente IS NULL OR p.id_producto IS NULL OR f.id_fuente IS NULL OR d.id_fecha IS NULL;
