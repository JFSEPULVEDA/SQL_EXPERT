-- Script para insertar datos de ejemplo en la base de datos de práctica
\c practice_db;

-- ====================
-- INSERTAR PAÍSES
-- ====================
INSERT INTO countries (country_name, country_code, region) VALUES
('Estados Unidos', 'US', 'América del Norte'),
('México', 'MX', 'América del Norte'),
('Canadá', 'CA', 'América del Norte'),
('España', 'ES', 'Europa'),
('Reino Unido', 'GB', 'Europa'),
('Alemania', 'DE', 'Europa'),
('Francia', 'FR', 'Europa'),
('Brasil', 'BR', 'América del Sur'),
('Argentina', 'AR', 'América del Sur'),
('Colombia', 'CO', 'América del Sur'),
('Chile', 'CL', 'América del Sur'),
('Japón', 'JP', 'Asia'),
('China', 'CN', 'Asia'),
('India', 'IN', 'Asia'),
('Australia', 'AU', 'Oceanía');

-- ====================
-- INSERTAR CLIENTES
-- ====================
INSERT INTO customers (first_name, last_name, email, phone, country_id, registration_date, customer_segment) VALUES
('Juan', 'Pérez', 'juan.perez@email.com', '+52-555-1234', 2, '2023-01-15', 'Gold'),
('María', 'García', 'maria.garcia@email.com', '+52-555-2345', 2, '2023-02-20', 'Platinum'),
('Carlos', 'López', 'carlos.lopez@email.com', '+52-555-3456', 2, '2023-03-10', 'Silver'),
('Ana', 'Martínez', 'ana.martinez@email.com', '+52-555-4567', 2, '2023-01-25', 'Gold'),
('Luis', 'Rodríguez', 'luis.rodriguez@email.com', '+52-555-5678', 2, '2023-04-05', 'Bronze'),
('Sofia', 'González', 'sofia.gonzalez@email.com', '+1-555-6789', 1, '2023-02-14', 'Platinum'),
('Diego', 'Hernández', 'diego.hernandez@email.com', '+52-555-7890', 2, '2023-03-20', 'Silver'),
('Isabella', 'Díaz', 'isabella.diaz@email.com', '+34-555-8901', 4, '2023-01-30', 'Gold'),
('Miguel', 'Torres', 'miguel.torres@email.com', '+52-555-9012', 2, '2023-05-12', 'Bronze'),
('Valentina', 'Flores', 'valentina.flores@email.com', '+56-555-0123', 11, '2023-02-28', 'Silver'),
('Santiago', 'Ramírez', 'santiago.ramirez@email.com', '+57-555-1234', 10, '2023-04-18', 'Gold'),
('Camila', 'Silva', 'camila.silva@email.com', '+55-555-2345', 8, '2023-03-08', 'Bronze'),
('Mateo', 'Morales', 'mateo.morales@email.com', '+54-555-3456', 9, '2023-06-22', 'Silver'),
('Emma', 'Vargas', 'emma.vargas@email.com', '+1-555-4567', 3, '2023-01-12', 'Platinum'),
('Lucas', 'Castro', 'lucas.castro@email.com', '+52-555-5678', 2, '2023-07-05', 'Bronze'),
('Mia', 'Ortiz', 'mia.ortiz@email.com', '+44-555-6789', 5, '2023-02-17', 'Gold'),
('Sebastián', 'Ruiz', 'sebastian.ruiz@email.com', '+49-555-7890', 6, '2023-05-30', 'Silver'),
('Olivia', 'Mendoza', 'olivia.mendoza@email.com', '+33-555-8901', 7, '2023-03-25', 'Platinum'),
('Nicolás', 'Cruz', 'nicolas.cruz@email.com', '+81-555-9012', 12, '2023-04-14', 'Bronze'),
('Sophia', 'Reyes', 'sophia.reyes@email.com', '+86-555-0123', 13, '2023-06-08', 'Silver'),
('Gabriel', 'Jiménez', 'gabriel.jimenez@email.com', '+91-555-1234', 14, '2023-01-20', 'Gold'),
('Ava', 'Muñoz', 'ava.munoz@email.com', '+61-555-2345', 15, '2023-07-15', 'Bronze'),
('Daniel', 'Rojas', 'daniel.rojas@email.com', '+52-555-3456', 2, '2023-02-05', 'Silver'),
('Emily', 'Navarro', 'emily.navarro@email.com', '+1-555-4567', 1, '2023-08-20', 'Platinum'),
('Pedro', 'Medina', 'pedro.medina@email.com', '+52-555-5678', 2, '2023-03-15', 'Gold');

-- ====================
-- INSERTAR CATEGORÍAS
-- ====================
INSERT INTO categories (category_name, description, parent_category_id) VALUES
('Electrónica', 'Productos electrónicos y tecnología', NULL),
('Computadoras', 'Laptops, desktops y accesorios', 1),
('Smartphones', 'Teléfonos móviles y accesorios', 1),
('Audio', 'Audífonos, bocinas y equipos de sonido', 1),
('Hogar', 'Productos para el hogar', NULL),
('Muebles', 'Muebles y decoración', 5),
('Cocina', 'Utensilios y electrodomésticos de cocina', 5),
('Ropa', 'Ropa y accesorios de moda', NULL),
('Ropa Hombre', 'Ropa para hombre', 8),
('Ropa Mujer', 'Ropa para mujer', 8),
('Deportes', 'Artículos deportivos y fitness', NULL),
('Libros', 'Libros físicos y digitales', NULL),
('Juguetes', 'Juguetes y juegos', NULL),
('Belleza', 'Productos de belleza y cuidado personal', NULL),
('Alimentos', 'Alimentos y bebidas', NULL);

-- ====================
-- INSERTAR PROVEEDORES
-- ====================
INSERT INTO suppliers (supplier_name, contact_name, email, phone, country_id, rating) VALUES
('Tech Solutions Inc', 'John Smith', 'contact@techsolutions.com', '+1-555-1111', 1, 4.5),
('Global Electronics', 'Zhang Wei', 'sales@globalelectronics.cn', '+86-555-2222', 13, 4.2),
('Euro Supplies', 'Hans Mueller', 'info@eurosupplies.de', '+49-555-3333', 6, 4.8),
('Latin Trade Co', 'Carlos Mendoza', 'ventas@latintrade.mx', '+52-555-4444', 2, 4.3),
('Asia Pacific Ltd', 'Yuki Tanaka', 'contact@asiapacific.jp', '+81-555-5555', 12, 4.6),
('Home Comfort', 'Marie Dubois', 'info@homecomfort.fr', '+33-555-6666', 7, 4.4),
('Sport World', 'Robert Johnson', 'sales@sportworld.com', '+1-555-7777', 1, 4.7),
('Fashion International', 'Isabella Rossi', 'contact@fashionintl.it', '+39-555-8888', 4, 4.5),
('Book Distributors', 'Emma Watson', 'info@bookdist.co.uk', '+44-555-9999', 5, 4.9),
('Toy Factory', 'Michael Chen', 'sales@toyfactory.cn', '+86-555-0000', 13, 4.1);

-- ====================
-- INSERTAR PRODUCTOS
-- ====================
INSERT INTO products (product_name, description, category_id, supplier_id, unit_price, cost_price, stock_quantity, reorder_level) VALUES
-- Electrónica - Computadoras
('Laptop Dell XPS 15', 'Laptop de alto rendimiento con procesador Intel i7', 2, 1, 1299.99, 950.00, 45, 10),
('Laptop HP Pavilion', 'Laptop ideal para estudiantes y profesionales', 2, 1, 799.99, 600.00, 60, 15),
('MacBook Pro 14"', 'Laptop Apple con chip M2', 2, 1, 1999.99, 1500.00, 30, 8),
('Monitor LG 27" 4K', 'Monitor UHD para diseño y gaming', 2, 2, 399.99, 280.00, 75, 20),
('Teclado Mecánico RGB', 'Teclado gaming con switches mecánicos', 2, 2, 89.99, 50.00, 120, 30),
('Mouse Logitech MX Master', 'Mouse ergonómico para productividad', 2, 1, 99.99, 65.00, 150, 40),

-- Smartphones
('iPhone 14 Pro', 'Smartphone Apple con cámara de 48MP', 3, 1, 1099.99, 800.00, 55, 15),
('Samsung Galaxy S23', 'Flagship Android con pantalla AMOLED', 3, 2, 899.99, 650.00, 70, 20),
('Google Pixel 7', 'Smartphone con la mejor cámara computacional', 3, 1, 599.99, 420.00, 80, 25),
('Xiaomi 13 Pro', 'Smartphone con carga rápida de 120W', 3, 2, 749.99, 500.00, 65, 18),

-- Audio
('AirPods Pro 2', 'Audífonos inalámbricos con cancelación de ruido', 4, 1, 249.99, 170.00, 90, 25),
('Sony WH-1000XM5', 'Audífonos over-ear premium', 4, 5, 349.99, 240.00, 50, 15),
('JBL Flip 6', 'Bocina portátil resistente al agua', 4, 2, 129.99, 80.00, 110, 30),
('Bose SoundLink', 'Bocina Bluetooth de alta calidad', 4, 1, 179.99, 120.00, 85, 22),

-- Hogar - Muebles
('Sofá Moderno 3 Plazas', 'Sofá cómodo para sala', 6, 6, 599.99, 380.00, 25, 5),
('Mesa de Centro Roble', 'Mesa de madera natural', 6, 6, 249.99, 150.00, 40, 10),
('Silla Ergonómica Oficina', 'Silla con soporte lumbar', 6, 6, 299.99, 180.00, 55, 12),
('Escritorio Ajustable', 'Escritorio de altura regulable', 6, 6, 449.99, 280.00, 30, 8),

-- Hogar - Cocina
('Licuadora Vitamix', 'Licuadora profesional de alta potencia', 7, 6, 399.99, 250.00, 45, 12),
('Cafetera Nespresso', 'Cafetera de cápsulas', 7, 6, 199.99, 130.00, 70, 18),
('Set Cuchillos Chef', 'Set profesional de 8 cuchillos', 7, 6, 149.99, 90.00, 60, 15),
('Air Fryer Digital', 'Freidora de aire de 5.8L', 7, 6, 129.99, 75.00, 95, 25),

-- Ropa Hombre
('Camisa Formal Blanca', 'Camisa de vestir 100% algodón', 9, 8, 49.99, 25.00, 200, 50),
('Jeans Levi\'s 501', 'Jeans clásicos de mezclilla', 9, 8, 89.99, 50.00, 150, 40),
('Polo Ralph Lauren', 'Polo de algodón premium', 9, 8, 79.99, 45.00, 120, 30),
('Zapatos Oxford', 'Zapatos de vestir de cuero', 9, 8, 129.99, 70.00, 80, 20),

-- Ropa Mujer
('Vestido Casual Flores', 'Vestido primavera-verano', 10, 8, 69.99, 35.00, 140, 35),
('Blusa Seda Natural', 'Blusa elegante de seda', 10, 8, 89.99, 48.00, 110, 28),
('Pantalón Yoga Premium', 'Leggings deportivos de alta calidad', 10, 7, 59.99, 30.00, 180, 45),
('Zapatillas Deportivas', 'Tenis para correr y fitness', 10, 7, 119.99, 65.00, 160, 40),

-- Deportes
('Mancuernas Ajustables 20kg', 'Set de mancuernas para entrenamiento', 11, 7, 149.99, 85.00, 70, 18),
('Yoga Mat Premium', 'Tapete de yoga antideslizante', 11, 7, 39.99, 20.00, 200, 50),
('Bicicleta Estática', 'Bicicleta para ejercicio en casa', 11, 7, 399.99, 250.00, 35, 10),
('Proteína Whey 2kg', 'Proteína en polvo sabor chocolate', 11, 7, 49.99, 28.00, 250, 60),

-- Libros
('Cien Años de Soledad', 'Novela de Gabriel García Márquez', 12, 9, 19.99, 10.00, 150, 40),
('El Principito', 'Clásico de Antoine de Saint-Exupéry', 12, 9, 14.99, 7.50, 180, 45),
('Don Quijote de la Mancha', 'Obra maestra de Cervantes', 12, 9, 24.99, 12.00, 120, 30),
('1984', 'Novela distópica de George Orwell', 12, 9, 16.99, 8.50, 200, 50),

-- Juguetes
('LEGO Star Wars Set', 'Set de construcción 500 piezas', 13, 10, 79.99, 45.00, 90, 25),
('Muñeca Barbie Dreamhouse', 'Casa de ensueño con accesorios', 13, 10, 199.99, 120.00, 50, 15),
('Hot Wheels Pista Looping', 'Pista de carreras con loop', 13, 10, 49.99, 28.00, 110, 30),
('Rompecabezas 1000 Piezas', 'Puzzle de paisaje europeo', 13, 10, 29.99, 15.00, 140, 35),

-- Belleza
('Crema Facial Anti-edad', 'Crema con retinol y vitamina C', 14, 8, 59.99, 30.00, 180, 45),
('Sérum Hidratante', 'Sérum con ácido hialurónico', 14, 8, 39.99, 20.00, 220, 55),
('Set Brochas Maquillaje', 'Set profesional de 12 brochas', 14, 8, 49.99, 25.00, 160, 40),
('Perfume Eau de Parfum', 'Fragancia floral de larga duración', 14, 8, 89.99, 45.00, 95, 25),

-- Alimentos
('Café Orgánico Colombia 1kg', 'Café de origen único', 15, 4, 24.99, 12.00, 300, 75),
('Aceite de Oliva Extra Virgen', 'Aceite premium español 1L', 15, 4, 19.99, 10.00, 250, 60),
('Miel de Abeja Pura 500g', 'Miel natural sin procesar', 15, 4, 14.99, 7.50, 200, 50),
('Té Verde Matcha Premium', 'Matcha ceremonial japonés 100g', 15, 5, 29.99, 15.00, 150, 40);

-- ====================
-- INSERTAR EMPLEADOS
-- ====================
INSERT INTO employees (first_name, last_name, email, phone, hire_date, job_title, department, salary, manager_id) VALUES
('Roberto', 'Sánchez', 'roberto.sanchez@company.com', '+52-555-1000', '2020-01-15', 'Director General', 'Dirección', 150000, NULL),
('Laura', 'Fernández', 'laura.fernandez@company.com', '+52-555-1001', '2020-03-20', 'Gerente de Ventas', 'Ventas', 80000, 1),
('Jorge', 'Ramírez', 'jorge.ramirez@company.com', '+52-555-1002', '2021-02-10', 'Gerente de Operaciones', 'Operaciones', 75000, 1),
('Patricia', 'Moreno', 'patricia.moreno@company.com', '+52-555-1003', '2021-06-15', 'Vendedor Senior', 'Ventas', 45000, 2),
('Ricardo', 'Gutiérrez', 'ricardo.gutierrez@company.com', '+52-555-1004', '2022-01-20', 'Vendedor', 'Ventas', 35000, 2),
('Carmen', 'Vega', 'carmen.vega@company.com', '+52-555-1005', '2022-04-12', 'Vendedor', 'Ventas', 35000, 2),
('Fernando', 'Ortega', 'fernando.ortega@company.com', '+52-555-1006', '2021-09-08', 'Coordinador de Inventario', 'Operaciones', 42000, 3),
('Gabriela', 'Ríos', 'gabriela.rios@company.com', '+52-555-1007', '2022-07-25', 'Analista de Datos', 'Operaciones', 48000, 3),
('Andrés', 'Campos', 'andres.campos@company.com', '+52-555-1008', '2023-01-10', 'Vendedor Junior', 'Ventas', 30000, 2),
('Mónica', 'Herrera', 'monica.herrera@company.com', '+52-555-1009', '2023-03-15', 'Asistente de Operaciones', 'Operaciones', 32000, 3);

-- ====================
-- INSERTAR ÓRDENES
-- ====================
-- Generar órdenes para los últimos 12 meses con datos variados
INSERT INTO orders (customer_id, order_date, shipped_date, delivery_date, status, payment_method, shipping_cost) VALUES
-- Enero 2024
(1, '2024-01-05 10:30:00', '2024-01-06 14:00:00', '2024-01-10 16:30:00', 'Delivered', 'Tarjeta de Crédito', 15.00),
(2, '2024-01-08 15:45:00', '2024-01-09 09:00:00', '2024-01-12 11:20:00', 'Delivered', 'PayPal', 12.00),
(3, '2024-01-12 09:20:00', '2024-01-13 10:30:00', '2024-01-17 14:00:00', 'Delivered', 'Tarjeta de Débito', 18.00),
(4, '2024-01-15 14:10:00', '2024-01-16 11:00:00', '2024-01-20 15:30:00', 'Delivered', 'Tarjeta de Crédito', 15.00),
(5, '2024-01-18 11:30:00', '2024-01-19 13:00:00', '2024-01-23 10:00:00', 'Delivered', 'Transferencia', 20.00),
(6, '2024-01-22 16:00:00', '2024-01-23 10:00:00', '2024-01-27 12:00:00', 'Delivered', 'PayPal', 15.00),
(7, '2024-01-25 10:45:00', '2024-01-26 14:30:00', '2024-01-30 16:00:00', 'Delivered', 'Tarjeta de Crédito', 12.00),

-- Febrero 2024
(8, '2024-02-02 13:20:00', '2024-02-03 09:00:00', '2024-02-07 11:00:00', 'Delivered', 'Tarjeta de Débito', 18.00),
(9, '2024-02-05 09:15:00', '2024-02-06 10:30:00', '2024-02-10 14:30:00', 'Delivered', 'PayPal', 15.00),
(10, '2024-02-09 15:30:00', '2024-02-10 11:00:00', '2024-02-14 13:00:00', 'Delivered', 'Tarjeta de Crédito', 20.00),
(11, '2024-02-12 11:00:00', '2024-02-13 14:00:00', '2024-02-17 10:30:00', 'Delivered', 'Transferencia', 15.00),
(12, '2024-02-16 14:40:00', '2024-02-17 09:30:00', '2024-02-21 15:00:00', 'Delivered', 'PayPal', 12.00),
(13, '2024-02-20 10:20:00', '2024-02-21 13:00:00', '2024-02-25 11:30:00', 'Delivered', 'Tarjeta de Crédito', 18.00),
(14, '2024-02-23 16:10:00', '2024-02-24 10:00:00', '2024-02-28 14:00:00', 'Delivered', 'Tarjeta de Débito', 15.00),

-- Marzo 2024
(15, '2024-03-01 09:30:00', '2024-03-02 11:00:00', '2024-03-06 13:30:00', 'Delivered', 'PayPal', 20.00),
(16, '2024-03-05 14:20:00', '2024-03-06 09:30:00', '2024-03-10 15:00:00', 'Delivered', 'Tarjeta de Crédito', 15.00),
(17, '2024-03-08 11:15:00', '2024-03-09 13:00:00', '2024-03-13 10:30:00', 'Delivered', 'Transferencia', 18.00),
(18, '2024-03-12 15:45:00', '2024-03-13 10:30:00', '2024-03-17 14:00:00', 'Delivered', 'PayPal', 12.00),
(19, '2024-03-15 10:00:00', '2024-03-16 14:00:00', '2024-03-20 11:00:00', 'Delivered', 'Tarjeta de Débito', 15.00),
(20, '2024-03-19 13:30:00', '2024-03-20 09:00:00', '2024-03-24 15:30:00', 'Delivered', 'Tarjeta de Crédito', 20.00),
(21, '2024-03-22 09:50:00', '2024-03-23 11:30:00', '2024-03-27 13:00:00', 'Delivered', 'PayPal', 15.00),
(22, '2024-03-26 14:15:00', '2024-03-27 10:00:00', '2024-03-31 12:30:00', 'Delivered', 'Transferencia', 18.00),

-- Abril 2024 - Más órdenes
(1, '2024-04-02 10:00:00', '2024-04-03 11:00:00', '2024-04-07 14:00:00', 'Delivered', 'Tarjeta de Crédito', 15.00),
(2, '2024-04-05 15:20:00', '2024-04-06 09:30:00', '2024-04-10 11:30:00', 'Delivered', 'PayPal', 12.00),
(3, '2024-04-09 11:40:00', '2024-04-10 13:00:00', '2024-04-14 15:00:00', 'Delivered', 'Tarjeta de Débito', 18.00),
(4, '2024-04-12 09:10:00', '2024-04-13 10:30:00', '2024-04-17 12:00:00', 'Delivered', 'Tarjeta de Crédito', 15.00),
(5, '2024-04-16 14:30:00', '2024-04-17 11:00:00', '2024-04-21 13:30:00', 'Delivered', 'Transferencia', 20.00),
(6, '2024-04-19 10:50:00', '2024-04-20 14:00:00', '2024-04-24 10:00:00', 'Delivered', 'PayPal', 15.00),
(7, '2024-04-23 15:15:00', '2024-04-24 09:30:00', '2024-04-28 11:30:00', 'Delivered', 'Tarjeta de Crédito', 12.00),
(8, '2024-04-26 11:25:00', '2024-04-27 13:00:00', NULL, 'Shipped', 'Tarjeta de Débito', 18.00),

-- Mayo 2024
(9, '2024-05-03 09:40:00', '2024-05-04 10:30:00', '2024-05-08 14:00:00', 'Delivered', 'PayPal', 15.00),
(10, '2024-05-07 14:00:00', '2024-05-08 11:00:00', '2024-05-12 13:30:00', 'Delivered', 'Tarjeta de Crédito', 20.00),
(11, '2024-05-10 10:30:00', '2024-05-11 14:00:00', '2024-05-15 10:30:00', 'Delivered', 'Transferencia', 15.00),
(12, '2024-05-14 15:50:00', '2024-05-15 09:30:00', '2024-05-19 12:00:00', 'Delivered', 'PayPal', 12.00),
(13, '2024-05-17 11:20:00', '2024-05-18 13:00:00', '2024-05-22 15:30:00', 'Delivered', 'Tarjeta de Crédito', 18.00),
(14, '2024-05-21 09:00:00', '2024-05-22 10:30:00', '2024-05-26 11:00:00', 'Delivered', 'Tarjeta de Débito', 15.00),
(15, '2024-05-24 14:35:00', '2024-05-25 11:00:00', NULL, 'Shipped', 'PayPal', 20.00),
(16, '2024-05-28 10:15:00', '2024-05-29 13:30:00', NULL, 'Shipped', 'Tarjeta de Crédito', 15.00),

-- Junio 2024
(17, '2024-06-01 15:20:00', '2024-06-02 09:00:00', '2024-06-06 14:30:00', 'Delivered', 'Transferencia', 18.00),
(18, '2024-06-05 11:45:00', '2024-06-06 13:00:00', '2024-06-10 10:00:00', 'Delivered', 'PayPal', 12.00),
(19, '2024-06-08 09:25:00', '2024-06-09 10:30:00', '2024-06-13 15:00:00', 'Delivered', 'Tarjeta de Débito', 15.00),
(20, '2024-06-12 14:10:00', '2024-06-13 11:00:00', '2024-06-17 13:00:00', 'Delivered', 'Tarjeta de Crédito', 20.00),
(21, '2024-06-15 10:40:00', '2024-06-16 14:00:00', '2024-06-20 11:30:00', 'Delivered', 'PayPal', 15.00),
(22, '2024-06-19 15:30:00', '2024-06-20 09:30:00', NULL, 'Shipped', 'Transferencia', 18.00),
(23, '2024-06-22 11:05:00', '2024-06-23 13:00:00', NULL, 'Shipped', 'Tarjeta de Crédito', 15.00),
(24, '2024-06-26 09:50:00', NULL, NULL, 'Processing', 'PayPal', 12.00),

-- Julio 2024
(25, '2024-07-02 14:25:00', '2024-07-03 10:00:00', '2024-07-07 14:00:00', 'Delivered', 'Tarjeta de Débito', 20.00),
(1, '2024-07-05 10:15:00', '2024-07-06 11:30:00', '2024-07-10 13:30:00', 'Delivered', 'Tarjeta de Crédito', 15.00),
(2, '2024-07-09 15:40:00', '2024-07-10 09:00:00', '2024-07-14 11:00:00', 'Delivered', 'PayPal', 18.00),
(3, '2024-07-12 11:30:00', '2024-07-13 13:30:00', NULL, 'Shipped', 'Transferencia', 12.00),
(4, '2024-07-16 09:20:00', '2024-07-17 10:00:00', NULL, 'Shipped', 'Tarjeta de Crédito', 15.00),
(5, '2024-07-19 14:45:00', NULL, NULL, 'Processing', 'PayPal', 20.00),
(6, '2024-07-23 10:35:00', NULL, NULL, 'Processing', 'Tarjeta de Débito', 15.00),
(7, '2024-07-26 15:10:00', NULL, NULL, 'Pending', 'Tarjeta de Crédito', 18.00),

-- Agosto 2024
(8, '2024-08-01 11:00:00', '2024-08-02 13:00:00', '2024-08-06 15:00:00', 'Delivered', 'PayPal', 12.00),
(9, '2024-08-05 09:30:00', '2024-08-06 10:30:00', '2024-08-10 12:30:00', 'Delivered', 'Transferencia', 15.00),
(10, '2024-08-08 14:20:00', '2024-08-09 11:00:00', NULL, 'Shipped', 'Tarjeta de Crédito', 20.00),
(11, '2024-08-12 10:50:00', '2024-08-13 14:00:00', NULL, 'Shipped', 'PayPal', 15.00),
(12, '2024-08-15 15:15:00', NULL, NULL, 'Processing', 'Tarjeta de Débito', 18.00),
(13, '2024-08-19 11:40:00', NULL, NULL, 'Processing', 'Tarjeta de Crédito', 12.00),
(14, '2024-08-22 09:05:00', NULL, NULL, 'Pending', 'PayPal', 15.00),
(15, '2024-08-26 14:30:00', NULL, NULL, 'Pending', 'Transferencia', 20.00),

-- Septiembre 2024
(16, '2024-09-02 10:20:00', '2024-09-03 11:30:00', '2024-09-07 14:00:00', 'Delivered', 'Tarjeta de Crédito', 15.00),
(17, '2024-09-06 15:45:00', '2024-09-07 09:00:00', NULL, 'Shipped', 'PayPal', 18.00),
(18, '2024-09-09 11:10:00', NULL, NULL, 'Processing', 'Tarjeta de Débito', 12.00),
(19, '2024-09-13 09:40:00', NULL, NULL, 'Processing', 'Tarjeta de Crédito', 15.00),
(20, '2024-09-16 14:25:00', NULL, NULL, 'Pending', 'PayPal', 20.00),
(21, '2024-09-20 10:55:00', NULL, NULL, 'Pending', 'Transferencia', 15.00),
(22, '2024-09-23 15:30:00', NULL, NULL, 'Pending', 'Tarjeta de Crédito', 18.00),

-- Octubre 2024 (mes actual)
(23, '2024-10-01 11:15:00', '2024-10-02 13:00:00', NULL, 'Shipped', 'PayPal', 12.00),
(24, '2024-10-05 09:45:00', NULL, NULL, 'Processing', 'Tarjeta de Débito', 15.00),
(25, '2024-10-08 14:35:00', NULL, NULL, 'Processing', 'Tarjeta de Crédito', 20.00),
(1, '2024-10-12 10:25:00', NULL, NULL, 'Pending', 'PayPal', 15.00),
(2, '2024-10-15 15:50:00', NULL, NULL, 'Pending', 'Transferencia', 18.00),
(3, '2024-10-18 11:05:00', NULL, NULL, 'Pending', 'Tarjeta de Crédito', 12.00),
(4, '2024-10-22 09:30:00', NULL, NULL, 'Cancelled', 'PayPal', 15.00);

-- ====================
-- INSERTAR DETALLES DE ÓRDENES
-- ====================
-- Order 1 - Cliente 1 (Gold)
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(1, 1, 1, 1299.99, 10), -- Laptop Dell con descuento
(1, 5, 1, 89.99, 0),    -- Teclado
(1, 6, 1, 99.99, 0);    -- Mouse

-- Order 2 - Cliente 2 (Platinum)
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(2, 3, 1, 1999.99, 15), -- MacBook con descuento Platinum
(2, 11, 1, 249.99, 15); -- AirPods con descuento

-- Order 3
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(3, 7, 1, 1099.99, 5),  -- iPhone
(3, 11, 1, 249.99, 5);  -- AirPods

-- Order 4
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(4, 8, 1, 899.99, 0),   -- Samsung Galaxy
(4, 13, 1, 129.99, 0);  -- Bocina JBL

-- Order 5
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(5, 15, 1, 599.99, 0),  -- Sofá
(5, 16, 1, 249.99, 0);  -- Mesa de Centro

-- Order 6 - Cliente 6 (Platinum)
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(6, 2, 1, 799.99, 15),  -- HP Pavilion
(6, 4, 1, 399.99, 15),  -- Monitor LG
(6, 5, 1, 89.99, 15);   -- Teclado

-- Order 7
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(7, 19, 1, 399.99, 0),  -- Licuadora
(7, 20, 1, 199.99, 0),  -- Cafetera
(7, 22, 1, 129.99, 0);  -- Air Fryer

-- Order 8
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(8, 23, 2, 49.99, 0),   -- Camisas
(8, 24, 1, 89.99, 5);   -- Jeans

-- Order 9
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(9, 27, 1, 69.99, 0),   -- Vestido
(9, 28, 1, 89.99, 0),   -- Blusa
(9, 29, 2, 59.99, 0);   -- Pantalones Yoga

-- Order 10
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(10, 31, 1, 149.99, 0), -- Mancuernas
(10, 32, 1, 39.99, 0),  -- Yoga Mat
(10, 34, 2, 49.99, 10); -- Proteína con descuento

-- Continuar con más detalles para las otras órdenes...
-- Order 11-20
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(11, 35, 3, 19.99, 0), (11, 36, 2, 14.99, 0),
(12, 39, 1, 79.99, 0), (12, 40, 1, 199.99, 5),
(13, 43, 1, 59.99, 0), (13, 44, 1, 39.99, 0),
(14, 7, 1, 1099.99, 15), (14, 11, 1, 249.99, 15),
(15, 33, 1, 399.99, 0), (15, 32, 2, 39.99, 0),
(16, 12, 1, 349.99, 0), (16, 13, 1, 129.99, 0),
(17, 17, 1, 299.99, 0), (17, 18, 1, 449.99, 0),
(18, 45, 3, 24.99, 0), (18, 46, 2, 19.99, 0),
(19, 30, 2, 119.99, 0), (19, 29, 1, 59.99, 0),
(20, 1, 1, 1299.99, 5), (20, 4, 1, 399.99, 5);

-- Order 21-40
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(21, 8, 1, 899.99, 0), (21, 14, 1, 179.99, 0),
(22, 25, 1, 79.99, 0), (22, 26, 2, 129.99, 0),
(23, 41, 1, 49.99, 0), (23, 42, 2, 29.99, 0),
(24, 10, 1, 749.99, 10), (24, 13, 1, 129.99, 10),
(25, 15, 1, 599.99, 0), (25, 16, 1, 249.99, 0), (25, 17, 1, 299.99, 0),
(26, 3, 1, 1999.99, 10), (26, 6, 1, 99.99, 10),
(27, 19, 1, 399.99, 0), (27, 20, 1, 199.99, 0),
(28, 35, 5, 19.99, 5), (28, 36, 3, 14.99, 5),
(29, 9, 1, 599.99, 0), (29, 11, 1, 249.99, 0),
(30, 31, 1, 149.99, 0), (30, 34, 3, 49.99, 5),
(31, 7, 1, 1099.99, 0), (31, 12, 1, 349.99, 0),
(32, 40, 1, 199.99, 0), (32, 41, 2, 49.99, 0),
(33, 27, 2, 69.99, 0), (33, 28, 1, 89.99, 0),
(34, 2, 1, 799.99, 15), (34, 5, 1, 89.99, 15),
(35, 24, 2, 89.99, 0), (35, 26, 1, 129.99, 0),
(36, 43, 2, 59.99, 0), (36, 44, 1, 39.99, 0),
(37, 45, 4, 24.99, 0), (37, 47, 2, 14.99, 0),
(38, 48, 1, 29.99, 0), (38, 35, 3, 19.99, 0),
(39, 8, 1, 899.99, 5), (39, 13, 1, 129.99, 5),
(40, 33, 1, 399.99, 0), (40, 32, 2, 39.99, 0);

-- Order 41-50
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(41, 17, 1, 299.99, 0), (41, 18, 1, 449.99, 0),
(42, 4, 1, 399.99, 0), (42, 5, 1, 89.99, 0),
(43, 30, 1, 119.99, 0), (43, 29, 2, 59.99, 0),
(44, 1, 1, 1299.99, 10), (44, 6, 1, 99.99, 0),
(45, 20, 1, 199.99, 0), (45, 22, 1, 129.99, 0),
(46, 39, 1, 79.99, 0), (46, 40, 1, 199.99, 0),
(47, 14, 1, 179.99, 0), (47, 13, 1, 129.99, 0),
(48, 23, 3, 49.99, 0), (48, 25, 1, 79.99, 0),
(49, 43, 1, 59.99, 0), (49, 44, 2, 39.99, 0),
(50, 3, 1, 1999.99, 15), (50, 11, 1, 249.99, 15);

-- Order 51-60
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(51, 7, 1, 1099.99, 0), (51, 9, 1, 599.99, 0),
(52, 31, 1, 149.99, 0), (52, 32, 1, 39.99, 0), (52, 34, 2, 49.99, 10),
(53, 35, 4, 19.99, 0), (53, 46, 3, 19.99, 0),
(54, 27, 1, 69.99, 0), (54, 28, 2, 89.99, 0),
(55, 10, 1, 749.99, 5), (55, 14, 1, 179.99, 0),
(56, 2, 1, 799.99, 10), (56, 4, 1, 399.99, 10),
(57, 15, 1, 599.99, 0), (57, 16, 1, 249.99, 0),
(58, 41, 1, 49.99, 0), (58, 42, 1, 29.99, 0),
(59, 19, 1, 399.99, 0), (59, 21, 1, 149.99, 0),
(60, 8, 1, 899.99, 0), (60, 12, 1, 349.99, 0);

-- Order 61-75
INSERT INTO order_details (order_id, product_id, quantity, unit_price, discount_percent) VALUES
(61, 30, 2, 119.99, 0), (61, 29, 1, 59.99, 0),
(62, 1, 1, 1299.99, 5), (62, 5, 1, 89.99, 0),
(63, 45, 5, 24.99, 0), (63, 47, 3, 14.99, 0),
(64, 33, 1, 399.99, 0), (64, 34, 3, 49.99, 5),
(65, 7, 1, 1099.99, 10), (65, 11, 1, 249.99, 10),
(66, 24, 2, 89.99, 0), (66, 26, 1, 129.99, 0),
(67, 43, 2, 59.99, 0), (67, 44, 1, 39.99, 0),
(68, 3, 1, 1999.99, 0), (68, 6, 1, 99.99, 0),
(69, 20, 1, 199.99, 0), (69, 22, 1, 129.99, 0),
(70, 17, 1, 299.99, 0), (70, 18, 1, 449.99, 0),
(71, 9, 1, 599.99, 0), (71, 13, 1, 129.99, 0),
(72, 39, 2, 79.99, 0), (72, 40, 1, 199.99, 0),
(73, 27, 2, 69.99, 0), (73, 30, 1, 119.99, 0),
(74, 48, 2, 29.99, 0), (74, 35, 4, 19.99, 0),
(75, 10, 1, 749.99, 0);

-- ====================
-- ACTUALIZAR LINE_TOTAL EN ORDER_DETAILS
-- ====================
UPDATE order_details
SET line_total = quantity * unit_price * (1 - discount_percent/100);

-- ====================
-- ACTUALIZAR TOTAL_AMOUNT EN ORDERS
-- ====================
UPDATE orders o
SET total_amount = (
    SELECT SUM(od.line_total) + o.shipping_cost - o.discount_amount
    FROM order_details od
    WHERE od.order_id = o.order_id
);

-- ====================
-- INSERTAR RESEÑAS DE PRODUCTOS
-- ====================
INSERT INTO product_reviews (product_id, customer_id, rating, review_text, review_date, is_verified_purchase) VALUES
(1, 1, 5, 'Excelente laptop, muy rápida y potente. La recomiendo 100%.', '2024-01-15 18:30:00', TRUE),
(3, 2, 5, 'La MacBook es increíble, la mejor inversión que he hecho.', '2024-01-17 10:20:00', TRUE),
(7, 3, 4, 'Buen teléfono, la cámara es espectacular. Batería dura todo el día.', '2024-01-20 14:45:00', TRUE),
(8, 4, 5, 'Me encanta mi Samsung, pantalla hermosa y muy rápido.', '2024-01-25 16:00:00', TRUE),
(2, 6, 4, 'Buena laptop para el precio, cumple con lo esperado.', '2024-02-20 11:30:00', TRUE),
(11, 2, 5, 'Los AirPods Pro son lo mejor, cancelación de ruido perfecta.', '2024-02-22 09:15:00', TRUE),
(12, 16, 5, 'Audífonos Sony increíbles, sonido de primera calidad.', '2024-03-12 15:40:00', TRUE),
(15, 5, 4, 'Sofá muy cómodo y bonito, llegó en perfectas condiciones.', '2024-02-05 17:20:00', TRUE),
(19, 7, 5, 'La licuadora es potente, hace smoothies perfectos.', '2024-03-05 12:00:00', TRUE),
(24, 3, 5, 'Los Levis nunca fallan, excelente calidad.', '2024-04-18 10:30:00', TRUE),
(33, 15, 5, 'Bicicleta excelente para hacer cardio en casa.', '2024-05-30 14:00:00', TRUE),
(35, 11, 4, 'Buen libro, García Márquez es un genio.', '2024-03-25 16:45:00', TRUE),
(39, 12, 5, 'Set de LEGO muy divertido, mi hijo lo ama.', '2024-04-10 11:00:00', TRUE),
(43, 8, 4, 'Buena crema, he notado mejoras en mi piel.', '2024-02-15 13:20:00', TRUE),
(45, 18, 5, 'El mejor café que he probado, muy aromático.', '2024-04-20 09:00:00', TRUE),
(10, 20, 4, 'Xiaomi ofrece gran relación calidad-precio.', '2024-05-15 15:30:00', TRUE),
(31, 10, 5, 'Mancuernas de excelente calidad, muy útiles.', '2024-06-05 10:15:00', TRUE),
(27, 9, 4, 'Vestido bonito y cómodo, me queda perfecto.', '2024-03-18 14:50:00', TRUE),
(4, 20, 5, 'Monitor 4K espectacular, colores vibrantes.', '2024-04-08 11:40:00', TRUE),
(22, 7, 5, 'Air Fryer increíble, cocino todo ahí ahora.', '2024-03-30 16:20:00', TRUE);

-- ====================
-- INSERTAR VENTAS POR EMPLEADO
-- ====================
INSERT INTO employee_sales (employee_id, order_id, commission_percent) VALUES
(4, 1, 5), (4, 2, 5), (4, 3, 5), (5, 4, 3), (5, 5, 3),
(6, 6, 3), (6, 7, 3), (4, 8, 5), (5, 9, 3), (6, 10, 3),
(4, 11, 5), (5, 12, 3), (6, 13, 3), (4, 14, 5), (5, 15, 3),
(6, 16, 3), (4, 17, 5), (5, 18, 3), (6, 19, 3), (4, 20, 5),
(5, 21, 3), (6, 22, 3), (9, 23, 2), (9, 24, 2), (4, 25, 5),
(5, 26, 3), (6, 27, 3), (4, 28, 5), (5, 29, 3), (6, 30, 3),
(4, 31, 5), (5, 32, 3), (9, 33, 2), (9, 34, 2), (4, 35, 5),
(6, 36, 3), (5, 37, 3), (4, 38, 5), (6, 39, 3), (5, 40, 3),
(4, 41, 5), (5, 42, 3), (6, 43, 3), (9, 44, 2), (4, 45, 5),
(5, 46, 3), (6, 47, 3), (4, 48, 5), (5, 49, 3), (6, 50, 3);

-- Actualizar commission_amount
UPDATE employee_sales es
SET commission_amount = (
    SELECT o.total_amount * es.commission_percent / 100
    FROM orders o
    WHERE o.order_id = es.order_id
);

-- ====================
-- ANÁLISIS Y ESTADÍSTICAS
-- ====================
-- Crear tabla de análisis
SELECT 'Base de datos creada exitosamente' as mensaje;
SELECT 'Total de países: ' || COUNT(*) FROM countries;
SELECT 'Total de clientes: ' || COUNT(*) FROM customers;
SELECT 'Total de productos: ' || COUNT(*) FROM products;
SELECT 'Total de órdenes: ' || COUNT(*) FROM orders;
SELECT 'Total de detalles de órdenes: ' || COUNT(*) FROM order_details;
SELECT 'Total de reseñas: ' || COUNT(*) FROM product_reviews;
SELECT 'Total de empleados: ' || COUNT(*) FROM employees;
