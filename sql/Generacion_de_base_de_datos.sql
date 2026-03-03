# Crear base de datos
# proyecto parte 2

DROP DATABASE IF EXISTS proyecto_tienda_abarrotes;
CREATE DATABASE proyecto_tienda_abarrotes;
USE proyecto_tienda_abarrotes;

-- -----------------------------------------------------
-- Crear Tablespace
-- -----------------------------------------------------
DROP TABLESPACE productos_tbs;
DROP TABLESPACE inventario_tbs;
DROP TABLESPACE clientes_tbs;

create tablespace productos_tbs add datafile 'productos_tbs.ibd' ENGINE='InnoDB';
create tablespace inventario_tbs add datafile 'inventario_tbs.ibd' ENGINE='InnoDB';
create tablespace clientes_tbs add datafile 'clientes_tbs.ibd' ENGINE='InnoDB';


-- -----------------------------------------------------
-- Table `Marcas`
-- -----------------------------------------------------
DROP TABLE IF EXISTS Marcas;

CREATE TABLE Marcas (
  id_marca INT NOT NULL,
  nombre VARCHAR(45) NOT NULL
  );

-- -----------------------------------------------------
-- Table `Categorias`
-- -----------------------------------------------------
DROP TABLE IF EXISTS Categorias;

CREATE TABLE Categorias (
  id_categoria INT NOT NULL,
  nombre VARCHAR(45) NOT NULL
  );

-- -----------------------------------------------------
-- Table `Productos`
-- -----------------------------------------------------
DROP TABLE IF EXISTS Productos;

CREATE TABLE Productos (
  id_producto INT NOT NULL,
  nombre VARCHAR(50) NOT NULL,
  codigo_barras VARCHAR(20) NOT NULL,
  descripcion VARCHAR(200) NULL,
  id_marca INT NOT NULL,
  id_categoria INT NOT NULL,
  unidad_medida VARCHAR(20) NOT NULL,
  precio_venta DECIMAL(10,2) NOT NULL,
  fecha_caducidad DATE NULL,
  disponibilidad TINYINT NULL
  ) tablespace productos_tbs;

-- -----------------------------------------------------
-- Table `Sucursales`
-- -----------------------------------------------------
DROP TABLE IF EXISTS Sucursales;

CREATE TABLE Sucursales (
  id_sucursal INT NOT NULL,
  nombre VARCHAR(45) NOT NULL,
  ubicacion VARCHAR(45) NOT NULL,
  ciudad VARCHAR(45) NOT NULL,
  telefono VARCHAR(20) NOT NULL
  );

-- -----------------------------------------------------
-- Table `Inventario`
-- -----------------------------------------------------
DROP TABLE IF EXISTS Inventario;

CREATE TABLE Inventario (
  id_inventario INT NOT NULL,
  id_producto INT NOT NULL,
  cantidad_actual INT NOT NULL,
  ultima_actualizacion DATE NOT NULL,
  cantidad_minima INT NOT NULL,
  fecha_caducidad DATE NULL,
  cantidad_maxima INT NOT NULL
  )TABLESPACE inventario_tbs;

-- -----------------------------------------------------
-- Table `Clientes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS Clientes ;

CREATE TABLE Clientes (
  id_cliente INT NOT NULL,
  nombre VARCHAR(45) NOT NULL,
  apellido VARCHAR(45) NOT NULL,
  email VARCHAR(60) NOT NULL,
  telefono VARCHAR(20) NOT NULL,
  direccion VARCHAR(60) NOT NULL,
  fecha_creacion DATE NOT NULL
  )TABLESPACE clientes_tbs;

-- -----------------------------------------------------
-- Table `Puestos`
-- -----------------------------------------------------
DROP TABLE IF EXISTS Puestos;

CREATE TABLE Puestos (
  id_puesto INT NOT NULL,
  nombre VARCHAR(45) NOT NULL,
  salario_min DECIMAL(10,2) NOT NULL,
  salario_max DECIMAL(10,2) NOT NULL
  );

-- -----------------------------------------------------
-- Table `Empleados`
-- -----------------------------------------------------
DROP TABLE IF EXISTS Empleados ;

CREATE TABLE Empleados (
  id_empleado INT NOT NULL,
  nombre VARCHAR(45) NOT NULL,
  apellido VARCHAR(45) NOT NULL,
  id_turno INT NOT NULL,
  id_puesto INT NOT NULL,
  email VARCHAR(45) NOT NULL,
  telefono VARCHAR(20) NOT NULL,
  salario DECIMAL(10,2) NOT NULL,
  id_sucursal INT NOT NULL,
  empleado_activo TINYINT NOT NULL,
  domicilio VARCHAR(60) NOT NULL,
  fecha_nacimiento DATE NOT NULL
  );

-- -----------------------------------------------------
-- Table `ventas_ticket`
-- -----------------------------------------------------
DROP TABLE IF EXISTS Ventas_ticket;

CREATE TABLE Ventas_ticket (
  id_venta INT NOT NULL,
  num_ticket VARCHAR(45) NOT NULL,
  id_cliente INT NULL,
  id_sucursal INT NOT NULL,
  fecha DATE NOT NULL,
  subtotal DECIMAL(12,2) NOT NULL,
  descuento_total DECIMAL(12,2) NOT NULL,
  impuestos DECIMAL(12,2) NOT NULL,
  total_pagar DECIMAL(12,2) NOT NULL,
  metodo_pago VARCHAR(45) NOT NULL,
  id_cajero INT NOT NULL
);

-- -----------------------------------------------------
-- Table `Ventas_detalles`
-- -----------------------------------------------------
DROP TABLE IF EXISTS Ventas_detalles;

CREATE TABLE Ventas_detalles (
  id_item INT NOT NULL,
  id_venta INT NOT NULL,
  cantidad INT NOT NULL,
  precio_unitario DECIMAL(10,2) NOT NULL,
  descuento_producto DECIMAL(10,2) NOT NULL,
  subtotal_por_item DECIMAL(12,2) NOT NULL,
  Inventario_id_inventario INT NOT NULL
  );

-- -----------------------------------------------------
-- Tabla 'Ventas por mes' fragmentada
-- -----------------------------------------------------
CREATE TABLE Ventas_por_anio (
  id_venta INT NOT NULL,
  num_ticket VARCHAR(45) NOT NULL,
  id_cliente INT NULL,
  id_sucursal INT NOT NULL,
  fecha DATE NOT NULL,
  subtotal DECIMAL(12,2) NOT NULL,
  descuento_total DECIMAL(12,2) NOT NULL,
  impuestos DECIMAL(12,2) NOT NULL,
  total_pagar DECIMAL(12,2) NOT NULL,
  metodo_pago VARCHAR(45) NOT NULL,
  id_cajero INT NOT NULL
)
PARTITION BY RANGE COLUMNS(fecha) (
	PARTITION p_0 VALUES LESS THAN ('2023-01-01'),
	PARTITION p_1 VALUES LESS THAN ('2024-01-01'),
	PARTITION p_2 VALUES LESS THAN ('2025-01-01'),
	PARTITION p_3 VALUES LESS THAN MAXVALUE
);

-- -----------------------------------------------------
-- Llenar tabla "Productos
-- -----------------------------------------------------

INSERT INTO Productos (id_producto, nombre, codigo_barras, descripcion, id_marca, id_categoria, unidad_medida, precio_venta, fecha_caducidad, disponibilidad) VALUES
(1, 'Leche Entera 1L', '7501000000011', 'Leche entera pasteurizada', 6, 1, 'Litro', 22.50, '2026-01-15', 1),
(2, 'Coca-Cola 600ml', '7501000000022', 'Refresco sabor cola', 2, 2, 'Mililitros', 15.00, '2026-03-10', 1),
(3, 'Sabritas Clasicas 45g', '7501000000033', 'Papas fritas clásicas', 11, 3, 'Gramos', 18.00, '2026-04-20', 1),
(4, 'Pan Blanco Bimbo', '7501000000044', 'Pan de caja blanco', 4, 4, 'Pieza', 35.00, '2025-11-05', 1),
(5, 'Frijoles Negros Refritos', '7501000000055', 'Frijoles refritos en lata', 9, 5, 'Gramos', 13.50, '2027-02-12', 1),
(6, 'Jabón Zote', '7501000000066', 'Jabón para ropa', 5, 6, 'Pieza', 9.50, NULL, 1),
(7, 'Shampoo Sedal 650ml', '7501000000077', 'Shampoo para todo tipo de cabello', 19, 7, 'Mililitros', 32.00, NULL, 1),
(8, 'Desinfectante Lysol', '7501000000088', 'Aerosol desinfectante', 19, 8, 'Mililitros', 48.00, NULL, 1),
(9, 'Jamón Virginia FUD 250g', '7501000000099', 'Jamón de pavo estilo Virginia', 31, 9, 'Gramos', 42.00, '2025-12-10', 1),
(10, 'Corn Flakes Kellogg’s 500g', '7501000000100', 'Cereal de maíz en hojuelas', 28, 10, 'Gramos', 39.00, '2026-08-01', 1),
(11, 'Salsa Valentina 370ml', '7501000000111', 'Salsa picante', 35, 11, 'Mililitros', 12.00, '2027-04-18', 1),
(12, 'Spaghetti La Moderna 200g', '7501000000122', 'Pasta tipo spaghetti', 29, 12, 'Gramos', 10.50, '2027-01-10', 1),
(13, 'Aceite Capullo 850ml', '7501000000133', 'Aceite vegetal comestible', 40, 13, 'Mililitros', 36.00, '2026-12-12', 1),
(14, 'Suero Electrolit Uva', '7501000000144', 'Suero sabor uva', 47, 14, 'Mililitros', 18.50, '2026-07-15', 1),
(15, 'Jugo Jumex Naranja 1L', '7501000000155', 'Jugo pasteurizado', 21, 15, 'Litro', 20.00, '2026-03-01', 1),
(16, 'Agua Ciel 1L', '7501000000166', 'Agua purificada sin gas', 46, 16, 'Litro', 10.00, '2026-06-10', 1),
(17, 'Maruchan Sabor Camarón', '7501000000177', 'Sopa instantánea', 43, 17, 'Gramos', 13.00, '2026-05-05', 1),
(18, 'Cacahuates Japoneses', '7501000000188', 'Botana de cacahuate cubierto', 12, 18, 'Gramos', 15.00, '2026-02-20', 1),
(19, 'Paleta Vero Mango', '7501000000199', 'Dulce enchilado sabor mango', 45, 19, 'Pieza', 2.50, '2026-10-10', 1),
(20, 'Yoghurt Yoplait Fresa 125g', '7501000000200', 'Yoghurt bajo en grasa', 49, 20, 'Gramos', 7.00, '2025-10-25', 1),
(21, 'Helado Napolitano 1L', '7501000000211', 'Helado de vainilla, chocolate y fresa', 50, 49, 'Litro', 55.00, '2025-12-31', 1),
(22, 'Papel Higiénico Suavel', '7501000000222', 'Paquete de 4 rollos', 18, 33, 'Pieza', 35.00, NULL, 1),
(23, 'Crema Corporal Nivea 200ml', '7501000000233', 'Crema hidratante', 19, 46, 'Mililitros', 48.00, NULL, 1),
(24, 'Queso Panela Lala 400g', '7501000000244', 'Queso fresco tipo panela', 6, 22, 'Gramos', 45.00, '2025-10-01', 1),
(25, 'Galletas Emperador', '7501000000255', 'Galletas rellenas de chocolate', 8, 45, 'Gramos', 14.00, '2026-01-20', 1),
(26, 'Detergente Ariel 1kg', '7501000000266', 'Detergente en polvo', 19, 32, 'Gramos', 32.00, NULL, 1),
(27, 'Café Legal 250g', '7501000000277', 'Café soluble', 5, 25, 'Gramos', 48.00, '2026-02-15', 1),
(28, 'Te Lipton Negro', '7501000000288', 'Té negro en bolsitas', 5, 26, 'Pieza', 38.00, '2027-01-01', 1),
(29, 'Gelatina D’Gari Fresa', '7501000000299', 'Gelatina en polvo', 5, 30, 'Gramos', 6.00, '2026-12-12', 1),
(30, 'Atún Tuny 140g', '7501000000300', 'Lata de atún en agua', 34, 5, 'Gramos', 15.00, '2026-04-20', 1),
(31, 'Yoghurt Oikos Natural', '7501000000311', 'Yoghurt estilo griego', 50, 20, 'Gramos', 12.00, '2025-10-18', 1),
(32, 'Huevos Blancos 12pz', '7501000000322', 'Docena de huevos', 24, 40, 'Pieza', 42.00, '2025-09-30', 1),
(33, 'Salsa Catsup Heinz', '7501000000333', 'Salsa de tomate estilo americano', 5, 11, 'Mililitros', 18.00, '2026-11-15', 1),
(34, 'Pure de Tomate Herdez', '7501000000344', 'Puré de tomate natural', 10, 48, 'Gramos', 9.00, '2026-03-15', 1),
(35, 'Nutrileche 1L', '7501000000355', 'Bebida láctea', 6, 1, 'Litro', 16.00, '2025-11-05', 1),
(36, 'Danonino Fresa 100g', '7501000000366', 'Postre lácteo para niños', 14, 27, 'Gramos', 6.50, '2025-10-15', 1),
(37, 'Salsa Maggi 100ml', '7501000000377', 'Sazonador líquido', 36, 11, 'Mililitros', 11.00, '2027-01-01', 1),
(38, 'Arroz SOS 1kg', '7501000000388', 'Arroz blanco extra', 24, 23, 'Gramos', 23.00, '2027-02-28', 1),
(39, 'Gatorade Mandarina 600ml', '7501000000399', 'Bebida hidratante', 13, 2, 'Mililitros', 16.00, '2026-07-30', 1),
(40, 'Avena Quaker 400g', '7501000000400', 'Avena instantánea', 42, 10, 'Gramos', 22.00, '2026-11-01', 1),
(41, 'Vitamina C Redoxon', '7501000000411', 'Suplemento alimenticio', 19, 44, 'Pieza', 95.00, '2027-01-01', 1),
(42, 'Crema para Café Nestlé', '7501000000422', 'Sustituto de crema para café', 1, 25, 'Gramos', 26.00, '2026-05-25', 1),
(43, 'Sal de Mesa La Fina', '7501000000433', 'Sal refinada yodada', 24, 24, 'Gramos', 7.50, '2027-03-03', 1),
(44, 'Knorr Caldo de Pollo', '7501000000444', 'Cubitos de caldo concentrado', 38, 47, 'Gramos', 28.00, '2027-01-01', 1),
(45, 'Mermelada Fresa McCormick', '7501000000455', 'Mermelada natural de fresa', 33, 50, 'Gramos', 19.00, '2026-09-09', 1),
(46, 'Chicles Clorets', '7501000000466', 'Chicles sin azúcar', 5, 19, 'Gramos', 10.00, '2026-10-10', 1),
(47, 'Helado Magnum', '7501000000477', 'Helado premium de chocolate', 5, 49, 'Pieza', 30.00, '2026-07-15', 1),
(48, 'Té Verde Arizona 680ml', '7501000000488', 'Té verde embotellado', 5, 26, 'Mililitros', 22.00, '2026-06-30', 1),
(49, 'Galletas Oreo', '7501000000499', 'Galletas de chocolate con crema', 5, 45, 'Gramos', 20.00, '2026-03-20', 1),
(50, 'Sardinas en salsa', '7501000000500', 'Sardinas enlatadas con salsa de tomate', 10, 5, 'Gramos', 18.00, '2027-01-15', 1);


-- -----------------------------------------------------
-- Llenar tabla "Marcas"
-- -----------------------------------------------------
INSERT INTO Marcas (id_marca, nombre) VALUES
(1, 'Nestlé'),
(2, 'Coca-Cola'),
(3, 'PepsiCo'),
(4, 'Bimbo'),
(5, 'Unilever'),
(6, 'Lala'),
(7, 'Alpura'),
(8, 'Gamesa'),
(9, 'La Costeña'),
(10, 'Herdez'),
(11, 'Sabritas'),
(12, 'Barcel'),
(13, 'Gatorade'),
(14, 'Danone'),
(15, 'Colgate'),
(16, 'Palmolive'),
(17, 'Johnson & Johnson'),
(18, 'Kimberly-Clark'),
(19, 'Procter & Gamble'),
(20, 'Bonafont'),
(21, 'Jumex'),
(22, 'Del Valle'),
(23, 'Santa Clara'),
(24, 'Great Value'),
(25, 'Chedraui'),
(26, 'Soriana'),
(27, 'HEB'),
(28, 'Kellogg’s'),
(29, 'La Moderna'),
(30, 'San Rafael'),
(31, 'Fud'),
(32, 'Zwan'),
(33, 'McCormick'),
(34, 'Tuny'),
(35, 'Valentina'),
(36, 'Maggi'),
(37, 'Maseca'),
(38, 'Knorr'),
(39, 'Nutrioli'),
(40, 'Capullo'),
(41, 'Mazola'),
(42, 'Quaker'),
(43, 'Maruchan'),
(44, 'Ricolino'),
(45, 'Vero'),
(46, 'Ciel'),
(47, 'Electrolit'),
(48, 'V8'),
(49, 'Yoplait'),
(50, 'Oikos');

-- -----------------------------------------------------
-- Llenar tabla "Categorias"
-- -----------------------------------------------------
INSERT INTO Categorias (id_categoria, nombre) VALUES
(1, 'Lácteos'),
(2, 'Bebidas'),
(3, 'Snacks'),
(4, 'Panadería'),
(5, 'Enlatados'),
(6, 'Limpieza'),
(7, 'Higiene Personal'),
(8, 'Cuidado del Hogar'),
(9, 'Carnes Frías'),
(10, 'Cereales'),
(11, 'Salsas'),
(12, 'Pastas'),
(13, 'Aceites'),
(14, 'Suplementos'),
(15, 'Jugos'),
(16, 'Agua'),
(17, 'Sopas'),
(18, 'Botanas'),
(19, 'Dulces'),
(20, 'Yogurt'),
(21, 'Congelados'),
(22, 'Quesos'),
(23, 'Arroz y Granos'),
(24, 'Especias'),
(25, 'Café'),
(26, 'Té'),
(27, 'Postres'),
(28, 'Conservas'),
(29, 'Productos Naturales'),
(30, 'Gelatinas'),
(31, 'Pan Dulce'),
(32, 'Detergentes'),
(33, 'Papel Higiénico'),
(34, 'Toallas Femeninas'),
(35, 'Desodorantes'),
(36, 'Pasta Dental'),
(37, 'Champús'),
(38, 'Rasuradoras'),
(39, 'Servilletas'),
(40, 'Huevos'),
(41, 'Leches Vegetales'),
(42, 'Comida Instantánea'),
(43, 'Bebidas Energéticas'),
(44, 'Vitaminas'),
(45, 'Galletas'),
(46, 'Cremas Corporales'),
(47, 'Caldos'),
(48, 'Purés'),
(49, 'Helados'),
(50, 'Mermeladas');
-- -----------------------------------------------------
-- Llenar tabla "Empleados"
-- -----------------------------------------------------
INSERT INTO Empleados (id_empleado, nombre, apellido, id_turno, id_puesto, email, telefono, salario, id_sucursal, empleado_activo, domicilio, fecha_nacimiento) VALUES
(1,'Rafael', 'González', 1, 2, 'rafael@gmail.com', '5512345678',  8500.00, 1, 1, 'Calle Juárez 123, CDMX', '2003-03-15' ),
(2, 'Victor', 'Santos', 2, 3, 'victor.santos@gmail.com', '5552345678', 7200.00, 2, 1, 'Av. Revolución 456, Guadalajara', '2004-07-22'),
(3, 'Jessica', 'Angeles', 1, 1, 'angeles_jess@gmail.com', '5553456789', 9500.00, 1, 1, 'Insurgentes 789, CDMX', '2004-11-05'),
(4, 'Renato', 'Ortiz', 3, 4, 'ren.ortiz@gmail.com', '5554567890', 6800.00, 3, 1, 'Zaragoza 101, Monterrey', '2004-01-30'),
(5, 'Elena', 'Pérez', 2, 2, 'elena.perez@outlook.com', '5555678901', 8000.00, 2, 1, 'Madero 202, Puebla', '1991-06-14'),
(6, 'Jorge', 'Díaz', 1, 3, 'jorge.diaz@outlook.com', '5556789012', 7400.00, 1, 1, 'Lerdo 303, CDMX', '1987-09-25'),
(7, 'Sofía', 'Ramírez', 2, 1, 'sofia.ramirez@outlook.com', '5557890123', 9000.00, 4, 1, 'Juárez 404, Querétaro', '1993-12-08'),
(8, 'Roberto', 'Sánchez', 3, 4, 'roberto.sanchez@outlook.com', '5558901234', 7000.00, 5, 1, 'Hidalgo 505, Toluca', '1989-04-17'),
(9, 'Claudia', 'Torres', 1, 2, 'claudia.torres@yahoo.com', '5559012345', 8200.00, 3, 1, 'Morelos 606, León', '1990-08-21'),
(10, 'Fernando', 'Vega', 2, 3, 'fernandovega@yahoo.com', '5550123456', 7600.00, 4, 1, 'Allende 707, Aguascalientes', '1986-02-11'),
(11, 'Lucía', 'Mendoza', 1, 1, 'lucia.mendoza@yahoo.com', '5551234568', 8800.00, 1, 1, 'Reforma 808, CDMX', '1994-05-19'),
(12, 'Diego', 'Castillo', 3, 4, 'diego.castillo@aol.com', '5552345679', 6900.00, 2, 1, 'Nieto 909, Guadalajara', '1991-10-03'),
(13, 'Paula', 'Ortega', 2, 2, 'paula.ortega@aol.com', '5553456780', 8100.00, 3, 1, 'Juárez 1010, Monterrey', '1988-07-12'),
(14, 'Andrés', 'Ruiz', 1, 3, 'andres.ruiz@aol.com', '5554567891', 7300.00, 4, 1, 'Zaragoza 1111, Puebla', '1984-03-27'),
(15, 'Carla', 'Jiménez', 2, 1, 'carla.jimenez@aol.com', '5555678902', 9200.00, 5, 1, 'Lerdo 1212, Toluca', '1995-09-01'),
(16, 'Raúl', 'Silva', 3, 4, 'raul.silva@aol.com', '5556789013', 7100.00, 1, 1, 'Madero 1313, León', '1983-11-14'),
(17, 'Verónica', 'Flores', 1, 2, 'veronica.flores@outlook.com', '5557890124', 8400.00, 2, 1, 'Hidalgo 1414, Aguascalientes', '1992-01-29'),
(18, 'Miguel', 'Rojas', 2, 3, 'miguel.rojas@outlook.com', '5558901235', 7500.00, 3, 1, 'Allende 1515, Querétaro', '1987-06-20'),
(19, 'Natalia', 'Gómez', 1, 1, 'natalia.gomez@outlook.com', '5559012346', 9600.00, 4, 1, 'Morelos 1616, CDMX', '1990-04-05'),
(20, 'Alberto', 'Navarro', 3, 4, 'alberto.navarro@outlook.com', '5550123457', 6700.00, 5, 1, 'Reforma 1717, Guadalajara', '1985-12-18'),
(21, 'Daniela', 'Espinoza', 2, 2, 'daniela.espinoza@gmail.com', '5551234569', 8300.00, 1, 1, 'Nieto 1818, Monterrey', '1993-08-10'),
(22, 'Oscar', 'Medina', 1, 3, 'oscar.medina@gmail.com', '5552345680', 7700.00, 2, 1, 'Juárez 1919, Puebla', '1989-02-26'),
(23, 'Patricia', 'Aguilar', 2, 1, 'patricia.aguilar@gmail.com', '5553456781', 8900.00, 3, 1, 'Zaragoza 2020, Toluca', '1991-07-09'),
(24, 'Enrique', 'Cruz', 3, 4, 'enrique.cruz@gmail.com', '5554567892', 7000.00, 4, 1, 'Lerdo 2121, León', '1986-10-15'),
(25, 'Adriana', 'Ponce', 1, 2, 'adriana.ponce@gmail.com', '5555678903', 8600.00, 5, 1, 'Madero 2222, Aguascalientes', '1994-03-23'),
(26, 'Gabriel', 'León', 2, 3, 'gabriel.leon@gmail.com', '5556789014', 7400.00, 1, 1, 'Hidalgo 2323, Querétaro', '1988-09-04'),
(27, 'Irene', 'Valdez', 1, 1, 'irene.valdez@yahoo.com', '5557890125', 9100.00, 2, 1, 'Allende 2424, CDMX', '1992-12-11'),
(28, 'Felipe', 'Soto', 3, 4, 'felipe.soto@yahoo.com', '5558901236', 6800.00, 3, 1, 'Morelos 2525, Guadalajara', '1987-05-17'),
(29, 'Teresa', 'Mora', 2, 2, 'teresa.mora@yahoo.com', '5559012347', 8000.00, 4, 1, 'Reforma 2626, Monterrey', '1990-11-28'),
(30, 'Hugo', 'Bravo', 1, 3, 'hugo.bravo@yahoo.com', '5550123458', 7600.00, 5, 1, 'Nieto 2727, Puebla', '1984-04-09'),
(31, 'Silvia', 'Rivas', 2, 1, 'silvia.rivas@yahoo.com', '5551234570', 9300.00, 1, 1, 'Juárez 2828, Toluca', '1995-01-13'),
(32, 'José', 'Campos', 3, 4, 'jose.campos@yahoo.com', '5552345681', 6900.00, 2, 1, 'Zaragoza 2929, León', '1983-08-22'),
(33, 'Miriam', 'Peña', 1, 2, 'miriam.pena@yahoo.com', '5553456782', 8200.00, 3, 1, 'Lerdo 3030, Aguascalientes', '1991-06-30'),
(34, 'Ricardo', 'Fuentes', 2, 3, 'ricardo.fuentes@icloud.com', '5554567893', 7500.00, 4, 1, 'Madero 3131, Querétaro', '1986-10-07'),
(35, 'Graciela', 'Salazar', 1, 1, 'graciela.salazar@icloud.com', '5555678904', 9400.00, 5, 1, 'Hidalgo 3232, CDMX', '1989-02-14'),
(36, 'Arturo', 'Delgado', 3, 4, 'arturo.delgado@icloud.com', '5556789015', 7100.00, 1, 1, 'Allende 3333, Guadalajara', '1985-07-26'),
(37, 'Lorena', 'Villanueva', 2, 2, 'lorena.villanueva@icloud.com', '5557890126', 8300.00, 2, 1, 'Morelos 3434, Monterrey', '1993-03-18'),
(38, 'César', 'Arias', 1, 3, 'cesar.arias@icloud.com', '5558901237', 7700.00, 3, 1, 'Reforma 3535, Puebla', '1988-11-02'),
(39, 'Brenda', 'Godínez', 2, 1, 'brenda.godinez@icloud.com', '5559012348', 9000.00, 4, 1, 'Nieto 3636, Toluca', '1990-05-24'),
(40, 'Manuel', 'Rangel', 3, 4, 'manuel.rangel@icloud.com', '5550123459', 6850.00, 5, 1, 'Juárez 3737, León', '1987-09-08'),
(41, 'Yolanda', 'Zamora', 1, 2, 'yolanda.zamora@icloud.com', '5551234571', 8100.00, 1, 1, 'Zaragoza 3838, Aguascalientes', '1992-04-16'),
(42, 'Ernesto', 'Montoya', 2, 3, 'ernesto.montoya@icloud.com', '5552345682', 7400.00, 2, 1, 'Lerdo 3939, Querétaro', '1986-12-01'),
(43, 'Clara', 'Mejía', 1, 1, 'clara.mejia@icloud.com', '5553456783', 9500.00, 3, 1, 'Madero 4040, CDMX', '1984-08-11'),
(44, 'Tomás', 'Herrera', 3, 4, 'tomas.herrera@icloud.com', '5554567894', 7000.00, 4, 1, 'Hidalgo 4141, Guadalajara', '1989-01-20'),
(45, 'Lucero', 'Pineda', 2, 2, 'lucero.pineda@icloud.com', '5555678905', 8200.00, 5, 1, 'Allende 4242, Monterrey', '1991-07-07'),
(46, 'Raquel', 'Cabrera', 1, 3, 'raquel.cabrera@icloud.com', '5556789016', 7600.00, 1, 1, 'Morelos 4343, Puebla', '1985-03-29'),
(47, 'Gerardo', 'Velasco', 2, 1, 'gerardo.velasco@outlook.com', '5557890127', 8800.00, 2, 1, 'Reforma 4444, Toluca', '1994-10-12'),
(48, 'Diana', 'Escobar', 3, 4, 'diana.escobar@outlook.com', '5558901238', 6950.00, 3, 1, 'Nieto 4545, León', '1988-06-15'),
(49, 'Samuel', 'Ibarra', 1, 2, 'samuel.ibarra@outlook.com', '5559012349', 8400.00, 4, 1, 'Juárez 4646, Aguascalientes', '1990-12-03'),
(50, 'Fabiola', 'Rueda', 2, 3, 'fabiola.rueda@outlook.com', '5550123460', 7300.00, 5, 1, 'Zaragoza 4747, Querétaro', '1987-04-25');
-- -----------------------------------------------------
-- Llenar tabla "Inventarios"
-- -----------------------------------------------------
INSERT INTO Inventario (id_inventario, id_producto, cantidad_actual, ultima_actualizacion, cantidad_minima, fecha_caducidad, cantidad_maxima) VALUES
(1, 1, 150, '2024-03-01', 20, '2026-06-01', 200),
(2, 2, 80, '2024-03-02', 10, '2026-12-15', 100),
(3, 3, 200, '2024-03-01', 30, '2026-01-25', 250),
(4, 4, 60, '2024-03-03', 15, '2027-01-10', 80),
(5, 5, 120, '2024-03-02', 25, '2027-11-20', 150),
(6, 6, 300, '2024-03-01', 50, '2028-11-20', 400),
(7, 7, 45, '2024-03-04', 5, '2028-09-30', 60),
(8, 8, 90, '2024-03-03', 20, '2026-03-01', 120),
(9, 9, 180, '2024-03-02', 40, '2026-12-31', 200),
(10, 10, 75, '2024-03-01', 10, '2027-10-25', 100),
(11, 11, 130, '2024-03-05', 20, '2027-02-14', 150),
(12, 12, 250, '2024-03-04', 30, '2026-05-15', 300),
(13, 13, 55, '2024-03-03', 8, '2025-08-17', 70),
(14, 14, 100, '2024-03-02', 15, '2025-12-05', 120),
(15, 15, 170, '2024-03-01', 25, '2028-01-16', 200),
(16, 16, 65, '2024-03-06', 12, '2026-04-11', 80),
(17, 17, 140, '2024-03-05', 30, '2026-01-01', 160),
(18, 18, 220, '2024-03-04', 40, '2027-04-17', 250),
(19, 19, 95, '2024-03-03', 20, '2028-11-11', 110),
(20, 20, 110, '2024-03-02', 25, '2027-05-05', 130),
(21, 1, 140, '2024-03-07', 20, '2026-06-01', 200),
(22, 2, 75, '2024-03-08', 10, '2028-12-15', 100),
(23, 3, 190, '2024-03-07', 30, '2026-09-15', 250),
(24, 4, 58, '2024-03-09', 15, '2028-01-10', 80),
(25, 5, 115, '2024-03-08', 25, '2028-11-20', 150),
(26, 6, 290, '2024-03-07', 50, '2028-12-31', 400),
(27, 7, 40, '2024-03-10', 5, '2027-09-30', 60),
(28, 8, 85, '2024-03-09', 20, '2026-03-01', 120),
(29, 9, 175, '2024-03-08', 40, '2026-03-16', 200),
(30, 10, 70, '2024-03-07', 10, '2026-10-25', 100),
(31, 11, 125, '2024-03-11', 20, '2025-02-14', 150),
(32, 12, 240, '2024-03-10', 30, '2027-01-13', 300),
(33, 13, 50, '2024-03-09', 8, '2027-08-17', 70),
(34, 14, 95, '2024-03-08', 15, '2027-12-05', 120),
(35, 15, 165, '2024-03-07', 25, '2027-10-05', 200),
(36, 16, 60, '2024-03-12', 12, '2025-04-11', 80),
(37, 17, 135, '2024-03-11', 30, '2025-01-01', 160),
(38, 18, 210, '2024-03-10', 40, '2027-01-01', 250),
(39, 19, 90, '2024-03-09', 20, '2026-11-11', 110),
(40, 20, 105, '2024-03-08', 25, '2025-05-05', 130),
(41, 1, 145, '2024-03-13', 20, '2025-06-01', 200),
(42, 2, 78, '2024-03-14', 10, '2026-12-15', 100),
(43, 3, 195, '2024-03-13', 30, '2027-12-15', 250),
(44, 4, 59, '2024-03-15', 15, '2025-01-10', 80),
(45, 5, 118, '2024-03-14', 25, '2027-11-20', 150),
(46, 6, 295, '2024-03-13', 50, '2026-11-20', 400),
(47, 7, 42, '2024-03-16', 5, '2028-09-30', 60),
(48, 8, 88, '2024-03-15', 20, '2025-03-01', 120),
(49, 9, 178, '2024-03-14', 40, '2025-03-01', 200),
(50, 10, 72, '2024-03-13', 10, '2027-10-25', 100);

-- -----------------------------------------------------
-- Llenar tabla "Clientes"
-- -----------------------------------------------------

INSERT INTO Clientes (id_cliente, nombre, apellido, email, telefono, direccion, fecha_creacion) VALUES 
(1, 'Juan', 'Alvarez', 'juan.alvarez@gmail.com', '5551111111', 'Calle 1 #100, Col. Centro', '2023-01-10'),
(2, 'Beatriz', 'Morales', 'beatriz.morales@gmail.com', '5551111112', 'Calle 2 #200, Col. Del Valle', '2023-01-12'),
(3, 'Raúl', 'Figueroa', 'raul.figueroa@gmail.com', '5551111113', 'Calle 3 #300, Col. Roma', '2023-01-14'),
(4, 'Dolores', 'Cervantes', 'dolores.cervantes@gmail.com', '5551111114', 'Calle 4 #400, Col. Condesa', '2023-01-15'),
(5, 'Emilio', 'Quintero', 'emilio.quintero@gmail.com', '5551111115', 'Calle 5 #500, Col. Narvarte', '2023-01-16'),
(6, 'Susana', 'Ríos', 'susana.rios@gmail.com', '5551111116', 'Calle 6 #600, Col. Escandón', '2023-01-18'),
(7, 'Víctor', 'Luna', 'victor.luna@gmail.com', '5551111117', 'Calle 7 #700, Col. Tepeyac', '2023-01-20'),
(8, 'Olga', 'Duarte', 'olga.duarte@gmail.com', '5551111118', 'Calle 8 #800, Col. Lindavista', '2023-01-22'),
(9, 'Héctor', 'Navarro', 'hector.navarro@gmail.com', '5551111119', 'Calle 9 #900, Col. Satélite', '2023-01-24'),
(10, 'Renata', 'Guerra', 'renata.guerra@gmail.com', '5551111120', 'Calle 10 #1000, Col. Polanco', '2023-01-26'),
(11, 'Agustín', 'Zepeda', 'agustin.zepeda@outlook.com', '5551111121', 'Calle 11 #1100, Col. Ajusco', '2024-01-28'),
(12, 'Cecilia', 'Varela', 'cecilia.varela@outlook.com', '5551111122', 'Calle 12 #1200, Col. Xochimilco', '2024-01-30'),
(13, 'Lorenzo', 'Padilla', 'lorenzo.padilla@outlook.com', '5551111123', 'Calle 13 #1300, Col. Iztapalapa', '2024-02-01'),
(14, 'Gloria', 'Serrano', 'gloria.serrano@outlook.com', '5551111124', 'Calle 14 #1400, Col. Tláhuac', '2024-02-03'),
(15, 'Marcos', 'Bautista', 'marcos.bautista@outlook.com', '5551111125', 'Calle 15 #1500, Col. Coyoacán', '2024-02-05'),
(16, 'Tania', 'Maldonado', 'tania.maldonado@outlook.com', '5551111126', 'Calle 16 #1600, Col. Benito Juárez', '2024-02-07'),
(17, 'Iván', 'Corona', 'ivan.corona@outlook.com', '5551111127', 'Calle 17 #1700, Col. Doctores', '2023-02-09'),
(18, 'Leticia', 'Palacios', 'leticia.palacios@outlook.com', '5551111128', 'Calle 18 #1800, Col. San Ángel', '2024-02-11'),
(19, 'Eduardo', 'Carrillo', 'eduardo.carrillo@outlook.com', '5551111129', 'Calle 19 #1900, Col. Portales', '2024-02-13'),
(20, 'Nadia', 'Escobedo', 'nadia.escobedo@outlook.com', '5551111130', 'Calle 20 #2000, Col. Obrera', '2024-02-15'),
(21, 'Cristóbal', 'Vargas', 'cristobal.vargas@icloud.com', '5551111131', 'Calle 21 #2100, Col. Balbuena', '2024-02-17'),
(22, 'Alicia', 'Méndez', 'alicia.mendez@icloud.com', '5551111132', 'Calle 22 #2200, Col. Anzures', '2024-02-19'),
(23, 'Félix', 'Roldán', 'felix.roldan@icloud.com', '5551111133', 'Calle 23 #2300, Col. Tacubaya', '2024-02-21'),
(24, 'Elisa', 'Fuentes', 'elisa.fuentes@icloud.com', '5551111134', 'Calle 24 #2400, Col. Chapultepec', '2024-02-23'),
(25, 'Darío', 'Godoy', 'dario.godoy@icloud.com', '5551111135', 'Calle 25 #2500, Col. La Villa', '2024-02-25'),
(26, 'Marta', 'Cano', 'marta.cano@icloud.com', '5551111136', 'Calle 26 #2600, Col. Peñón', '2024-02-27'),
(27, 'Julio', 'Santacruz', 'julio.santacruz@icloud.com', '5551111137', 'Calle 27 #2700, Col. Coapa', '2024-03-01'),
(28, 'Rosa', 'Monroy', 'rosa.monroy@icloud.com', '5551111138', 'Calle 28 #2800, Col. Mixcoac', '2024-03-03'),
(29, 'Alan', 'Zamudio', 'alan.zamudio@icloud.com', '5551111139', 'Calle 29 #2900, Col. Tizapán', '2024-03-05'),
(30, 'Paola', 'Landeros', 'paola.landeros@icloud.com', '5551111140', 'Calle 30 #3000, Col. Santa Fe', '2024-03-07'),
(31, 'Leonardo', 'Rascón', 'leonardo.rascon@icloud.com', '5551111141', 'Calle 31 #3100, Col. Ajusco Medio', '2024-03-09'),
(32, 'Camila', 'Villaseñor', 'camila.villasenor@icloud.com', '5551111142', 'Calle 32 #3200, Col. Perisur', '2024-03-11'),
(33, 'Uriel', 'Beltrán', 'uriel.beltran@icloud.com', '5551111143', 'Calle 33 #3300, Col. Indios Verdes', '2024-03-13'),
(34, 'Abril', 'Calderón', 'abril.calderon@icloud.com', '5551111144', 'Calle 34 #3400, Col. Observatorio', '2024-03-15'),
(35, 'Mateo', 'Lozano', 'mateo.lozano@icloud.com', '5551111145', 'Calle 35 #3500, Col. Cuauhtémoc', '2024-03-17'),
(36, 'Valeria', 'Avalos', 'valeria.avalos@icloud.com', '5551111146', 'Calle 36 #3600, Col. Nápoles', '2024-03-19'),
(37, 'Sebastián', 'Ramos', 'sebastian.ramos@aol.com', '5551111147', 'Calle 37 #3700, Col. San Rafael', '2024-03-21'),
(38, 'Isabel', 'Leal', 'isabel.leal@aol.com', '5551111148', 'Calle 38 #3800, Col. Popotla', '2024-03-23'),
(39, 'Ángel', 'Cota', 'angel.cota@aol.com', '5551111149', 'Calle 39 #3900, Col. Clavería', '2024-03-25'),
(40, 'Danna', 'Pacheco', 'danna.pacheco@aol.com', '5551111150', 'Calle 40 #4000, Col. Paraje San Juan', '2024-03-27'),
(41, 'Emiliano', 'Quiroz', 'emiliano.quiroz@aol.com', '5551111151', 'Calle 41 #4100, Col. Ex-Hacienda Coapa', '2025-03-29'),
(42, 'Vanessa', 'Arreola', 'vanessa.arreola@aol.com', '5551111152', 'Calle 42 #4200, Col. Jardines del Pedregal', '2025-03-31'),
(43, 'Adán', 'Saucedo', 'adan.saucedo@aol.com', '5551111153', 'Calle 43 #4300, Col. Lomas de Sotelo', '2025-04-02'),
(44, 'Karina', 'Téllez', 'karina.tellez@aol.com', '5551111154', 'Calle 44 #4400, Col. Peñón de los Baños', '2025-04-04'),
(45, 'Leonel', 'Ugalde', 'leonel.ugalde@yahoo.com', '5551111155', 'Calle 45 #4500, Col. Ejército Nacional', '2025-04-06'),
(46, 'Mariana', 'Zambrano', 'mariana.zambrano@yahoo.com', '5551111156', 'Calle 46 #4600, Col. Granada', '2025-04-08'),
(47, 'Kevin', 'Solorio', 'kevin.solorio@yahoo.com', '5551111157', 'Calle 47 #4700, Col. Nochebuena', '2025-04-10'),
(48, 'Erika', 'Cordero', 'erika.cordero@yahoo.com', '5551111158', 'Calle 48 #4800, Col. Country Club', '2025-04-12'),
(49, 'Joaquín', 'Puga', 'joaquin.puga@yahoo.com', '5551111159', 'Calle 49 #4900, Col. Vista Hermosa', '2025-04-14'),
(50, 'Sandra', 'Ocampo', 'sandra.ocampo@yahoo.com', '5551111160', 'Calle 50 #5000, Col. Industrial', '2025-04-16');
-- SELECT * FROM Productos WHERE nombre LIKE '%Coca-Cola%';

-- -----------------------------------------------------
-- Llenar tabla "Puestos"
-- -----------------------------------------------------

Insert into Puestos(id_puesto, nombre, salario_min, salario_max) values 
(1,'Cajero',4000.00, 6000.00),
(2,'Almacen',5000.00, 8000.00),
(3,'Cargador',4000.00, 6000.00),
(4,'Seguridad',4000.00, 6000.00),
(5,'Panadero',6000.00, 8000.00),
(6,'Carnicero',6000.00, 8000.00),
(7,'Pescadero',6000.00, 8000.00),
(8,'Subgerente',8000.00, 10000.00),
(9,'Gerente',16000.00, 20000.00),
(10,'Ayudante de tienda',3000.00, 5000.00),
(11, 'Repartidor', 5000.00, 7000.00),
(12, 'Supervisor de Caja', 7000.00, 9000.00),
(13, 'Encargado de Abarrotes', 6000.00, 8000.00),
(14, 'Auxiliar de Limpieza', 3500.00, 5000.00),
(15, 'Auxiliar de Almacén', 4500.00, 6500.00),
(16, 'Surtidor de Estantes', 4000.00, 6000.00),
(17, 'Jefe de Piso', 9000.00, 12000.00),
(18, 'Encargado de Frutas y Verduras', 5500.00, 7500.00),
(19, 'Auxiliar de Panadería', 4500.00, 6000.00),
(20, 'Auxiliar de Carnicería', 4500.00, 6000.00),
(21, 'Auxiliar de Pescadería', 4500.00, 6000.00),
(22, 'Encargado de Limpieza', 5000.00, 6500.00),
(23, 'Promotor de Ventas', 5000.00, 7000.00),
(24, 'Atención al Cliente', 4500.00, 6500.00),
(25, 'Encargado de Bodega', 7000.00, 9000.00),
(26, 'Auxiliar Administrativo', 6000.00, 8000.00),
(27, 'Contador', 10000.00, 15000.00),
(28, 'Auditor Interno', 9000.00, 13000.00),
(29, 'Encargado de Seguridad', 6000.00, 8000.00),
(30, 'Mantenimiento General', 5000.00, 7000.00),
(31, 'Técnico en Refrigeración', 7000.00, 10000.00),
(32, 'Encargado de Tienda en Línea', 8000.00, 11000.00),
(33, 'Empacador', 3000.00, 4500.00),
(34, 'Diseñador Gráfico', 9000.00, 12000.00),
(35, 'Especialista en Marketing', 10000.00, 13000.00),
(36, 'Supervisor de Almacén', 8000.00, 10000.00),
(37, 'Chofer de Camión', 6000.00, 9000.00),
(38, 'Capturista de Datos', 5000.00, 7000.00),
(39, 'Telefonista', 4000.00, 6000.00),
(40, 'Reclutador de Personal', 7000.00, 10000.00),
(41, 'Psicólogo Organizacional', 11000.00, 15000.00),
(42, 'Encargado de RRHH', 10000.00, 14000.00),
(43, 'Desarrollador de Sistemas', 12000.00, 18000.00),
(44, 'Soporte Técnico', 8000.00, 11000.00),
(45, 'Encargado de Compras', 9000.00, 13000.00),
(46, 'Auxiliar de Compras', 6000.00, 8000.00),
(47, 'Coordinador de Logística', 10000.00, 14000.00),
(48, 'Encargado de Inventario', 7000.00, 9000.00),
(49, 'Ayudante de Mantenimiento', 4000.00, 6000.00),
(50, 'Guardia Nocturno', 4000.00, 6000.00);

-- -----------------------------------------------------
-- Llenar tabla ventas_ticket
-- -----------------------------------------------------

INSERT INTO ventas_ticket 
(id_venta, num_ticket, id_cliente, id_sucursal, fecha, subtotal, descuento_total, impuestos, total_pagar, metodo_pago, id_cajero) VALUES
(1, 'TCKT-0001', 3, 1, '2022-01-05', 1500.00, 100.00, 224.00, 1624.00, 'Efectivo', 2),
(2, 'TCKT-0002', 7, 2, '2022-01-10', 3200.00, 200.00, 480.00, 3480.00, 'Tarjeta', 4),
(3, 'TCKT-0003', 15, 3, '2022-01-15', 870.00, 50.00, 131.20, 951.20, 'Tarjeta', 1),
(4, 'TCKT-0004', 10, 1, '2022-01-20', 4200.00, 300.00, 624.00, 4524.00, 'Efectivo', 7),
(5, 'TCKT-0005', 5, 5, '2022-01-25', 2150.00, 100.00, 328.00, 2378.00, 'Tarjeta', 6),
(6, 'TCKT-0006', 18, 2, '2022-01-30', 980.00, 0.00, 156.80, 1136.80, 'Efectivo', 8),
(7, 'TCKT-0007', 2, 4, '2022-02-04', 3500.00, 200.00, 528.00, 3828.00, 'Efectivo', 5),
(8, 'TCKT-0008', 9, 3, '2022-02-09', 2780.00, 180.00, 416.00, 3016.00, 'Tarjeta', 3),
(9, 'TCKT-0009', 14, 1, '2022-02-14', 1350.00, 50.00, 208.00, 1508.00, 'Tarjeta', 9),
(10, 'TCKT-0010', 20, 5, '2022-02-19', 4990.00, 300.00, 748.80, 5438.80, 'Efectivo', 2),
(11, 'TCKT-0011', 1, 2, '2022-02-24', 1640.00, 80.00, 249.60, 1809.60, 'Tarjeta', 10),
(12, 'TCKT-0012', 12, 4, '2022-03-01', 2250.00, 100.00, 344.00, 2494.00, 'Efectivo', 3),
(13, 'TCKT-0013', 4, 5, '2022-03-06', 3100.00, 200.00, 464.00, 3364.00, 'Tarjeta', 6),
(14, 'TCKT-0014', 8, 3, '2022-03-11', 980.00, 40.00, 150.40, 1090.40, 'Efectivo', 1),
(15, 'TCKT-0015', 17, 1, '2022-03-16', 4500.00, 250.00, 680.00, 4930.00, 'Tarjeta', 4),
(16, 'TCKT-0016', 6, 2, '2022-03-21', 1990.00, 90.00, 304.00, 2204.00, 'Efectivo', 7),
(17, 'TCKT-0017', 11, 3, '2022-03-26', 2800.00, 150.00, 424.00, 3074.00, 'Tarjeta', 5),
(18, 'TCKT-0018', 19, 4, '2022-03-31', 1450.00, 70.00, 220.80, 1600.80, 'Efectivo', 9),
(19, 'TCKT-0019', 13, 5, '2022-04-05', 3780.00, 200.00, 572.80, 4152.80, 'Tarjeta', 8),
(20, 'TCKT-0020', 16, 1, '2022-04-10', 1250.00, 50.00, 192.00, 1392.00, 'Efectivo', 6),
(21, 'TCKT-0021', 2, 3, '2022-04-15', 3100.00, 100.00, 480.00, 3480.00, 'Tarjeta', 3),
(22, 'TCKT-0022', 7, 2, '2023-01-05', 980.00, 20.00, 153.60, 1113.60, 'Efectivo', 2),
(23, 'TCKT-0023', 15, 5, '2023-01-10', 4500.00, 300.00, 672.00, 4872.00, 'Efectivo', 10),
(24, 'TCKT-0024', 9, 4, '2023-01-15', 1890.00, 90.00, 288.00, 2088.00, 'Tarjeta', 5),
(25, 'TCKT-0025', 5, 1, '2023-01-20', 2700.00, 120.00, 412.80, 2992.80, 'Efectivo', 1),
(26, 'TCKT-0026', 14, 3, '2023-01-25', 1350.00, 0.00, 216.00, 1566.00, 'Tarjeta', 7),
(27, 'TCKT-0027', 18, 2, '2023-01-30', 2250.00, 150.00, 336.00, 2436.00, 'Efectivo', 6),
(28, 'TCKT-0028', 10, 4, '2023-02-04', 3800.00, 250.00, 568.00, 4118.00, 'Tarjeta', 8),
(29, 'TCKT-0029', 1, 5, '2023-02-09', 1590.00, 80.00, 241.60, 1751.60, 'Efectivo', 9),
(30, 'TCKT-0030', 12, 1, '2023-02-14', 3200.00, 200.00, 480.00, 3480.00, 'Tarjeta', 4),
(31, 'TCKT-0031', 6, 2, '2023-02-19', 1450.00, 50.00, 224.00, 1624.00, 'Efectivo', 2),
(32, 'TCKT-0032', 20, 3, '2023-02-24', 2780.00, 120.00, 425.60, 3085.60, 'Tarjeta', 3),
(33, 'TCKT-0033', 4, 4, '2023-03-01', 980.00, 40.00, 150.40, 1090.40, 'Efectivo', 10),
(34, 'TCKT-0034', 11, 5, '2023-03-06', 3500.00, 180.00, 531.20, 3851.20, 'Tarjeta', 5),
(35, 'TCKT-0035', 3, 1, '2023-03-11', 4200.00, 200.00, 640.00, 4640.00, 'Efectivo', 7),
(36, 'TCKT-0036', 19, 2, '2023-03-16', 1100.00, 50.00, 168.00, 1218.00, 'Tarjeta', 6),
(37, 'TCKT-0037', 16, 3, '2024-01-05', 2990.00, 150.00, 454.40, 3294.40, 'Efectivo', 8),
(38, 'TCKT-0038', 8, 4, '2024-01-10', 1450.00, 90.00, 217.60, 1577.60, 'Tarjeta', 9),
(39, 'TCKT-0039', 13, 5, '2024-01-15', 4800.00, 250.00, 728.00, 5278.00, 'Efectivo', 2),
(40, 'TCKT-0040', 17, 1, '2024-01-20', 2150.00, 100.00, 328.00, 2378.00, 'Tarjeta', 1),
(41, 'TCKT-0041', 7, 2, '2024-01-25', 870.00, 20.00, 136.00, 986.00, 'Efectivo', 4),
(42, 'TCKT-0042', 9, 3, '2024-01-30', 3200.00, 200.00, 480.00, 3480.00, 'Tarjeta', 7),
(43, 'TCKT-0043', 15, 4, '2024-02-04', 1780.00, 80.00, 272.00, 1972.00, 'Efectivo', 3),
(44, 'TCKT-0044', 5, 5, '2024-02-09', 4500.00, 300.00, 672.00, 4872.00, 'Tarjeta', 5),
(45, 'TCKT-0045', 2, 1, '2024-02-14', 2100.00, 100.00, 320.00, 2320.00, 'Efectivo', 6),
(46, 'TCKT-0046', 14, 2, '2024-02-19', 1250.00, 50.00, 192.00, 1392.00, 'Tarjeta', 8),
(47, 'TCKT-0047', 19, 3, '2024-02-24', 3400.00, 200.00, 512.00, 3712.00, 'Efectivo', 9),
(48, 'TCKT-0048', 10, 4, '2024-02-29', 2780.00, 150.00, 420.80, 3050.80, 'Tarjeta', 2),
(49, 'TCKT-0049', 18, 5, '2024-03-05', 1450.00, 70.00, 220.80, 1600.80, 'Efectivo', 10),
(50, 'TCKT-0050', 12, 1, '2024-03-10', 3800.00, 200.00, 608.00, 4208.00, 'Tarjeta', 4);

-- -----------------------------------------------------
-- Llenar tabla Sucursales
-- -----------------------------------------------------

INSERT INTO Sucursales (id_sucursal, nombre, ubicacion, ciudad, telefono) VALUES
(1, 'Abarrotes La Esperanza', 'Av. Reforma 101, CDMX', 'CDMX', '555-300-0001'),
(2, 'Abarrotes San José', 'Av. Juárez 202, Monterrey', 'Monterrey', '555-300-0002'),
(3, 'Abarrotes El Sol', 'Blvd. Colosio 303, Guadalajara', 'Guadalajara', '555-300-0003'),
(4, 'Abarrotes La Esperanza', 'Calle Hidalgo 404, Puebla', 'Puebla', '555-300-0004'),
(5, 'Abarrotes San Pedro', 'Av. Insurgentes 505, Toluca', 'Toluca', '555-300-0005'),
(6, 'Abarrotes Los Pinos', 'Calle Morelos 606, Cancún', 'Cancún', '555-300-0006'),
(7, 'Abarrotes La Fe', 'Av. Universidad 707, Mérida', 'Mérida', '555-300-0007'),
(8, 'Abarrotes El Centro', 'Blvd. Revolución 808, Torreón', 'Torreón', '555-300-0008'),
(9, 'Abarrotes San Rafael', 'Av. Central 909, León', 'León', '555-300-0009'),
(10, 'Abarrotes La Luz', 'Calle Independencia 1010, Querétaro', 'Querétaro', '555-300-0010'),
(11, 'Abarrotes El Progreso', 'Av. Chapultepec 1111, CDMX', 'CDMX', '555-300-0011'),
(12, 'Abarrotes Santa Rosa', 'Blvd. Díaz Ordaz 1212, Monterrey', 'Monterrey', '555-300-0012'),
(13, 'Abarrotes La Esperanza', 'Calle Juárez 1313, San Luis Potosí', 'San Luis Potosí', '555-300-0013'),
(14, 'Abarrotes San Antonio', 'Av. Revolución 1414, Veracruz', 'Veracruz', '555-300-0014'),
(15, 'Abarrotes El Encino', 'Av. Hidalgo 1515, Chihuahua', 'Chihuahua', '555-300-0015'),
(16, 'Abarrotes La Flor', 'Blvd. Colosio 1616, Cancún', 'Cancún', '555-300-0016'),
(17, 'Abarrotes San Juan', 'Av. Universidad 1717, Aguascalientes', 'Aguascalientes', '555-300-0017'),
(18, 'Abarrotes La Unión', 'Calle Madero 1818, Morelia', 'Morelia', '555-300-0018'),
(19, 'Abarrotes La Esperanza', 'Av. Patria 1919, Guadalajara', 'Guadalajara', '555-300-0019'),
(20, 'Abarrotes La Estrella', 'Blvd. Miguel Alemán 2020, Puebla', 'Puebla', '555-300-0020'),
(21, 'Abarrotes San Miguel', 'Av. Insurgentes 2121, Tijuana', 'Tijuana', '555-300-0021'),
(22, 'Abarrotes El Roble', 'Calle 5 de Mayo 2222, Hermosillo', 'Hermosillo', '555-300-0022'),
(23, 'Abarrotes La Amistad', 'Av. Revolución 2323, Saltillo', 'Saltillo', '555-300-0023'),
(24, 'Abarrotes Santa Cruz', 'Calle Juárez 2424, Villahermosa', 'Villahermosa', '555-300-0024'),
(25, 'Abarrotes San Martín', 'Blvd. López Mateos 2525, León', 'León', '555-300-0025'),
(26, 'Abarrotes La Esperanza', 'Av. Universidad 2626, Monterrey', 'Monterrey', '555-300-0026'),
(27, 'Abarrotes El Paraíso', 'Calle Hidalgo 2727, CDMX', 'CDMX', '555-300-0027'),
(28, 'Abarrotes Los Ángeles', 'Blvd. Revolución 2828, Torreón', 'Torreón', '555-300-0028'),
(29, 'Abarrotes San Gabriel', 'Av. Morelos 2929, Mérida', 'Mérida', '555-300-0029'),
(30, 'Abarrotes La Guadalupana', 'Calle Central 3030, Guadalajara', 'Guadalajara', '555-300-0030'),
(31, 'Abarrotes El Porvenir', 'Av. Reforma 3131, Puebla', 'Puebla', '555-300-0031'),
(32, 'Abarrotes San Jorge', 'Blvd. Juárez 3232, Querétaro', 'Querétaro', '555-300-0032'),
(33, 'Abarrotes La Esperanza', 'Calle Hidalgo 3333, Toluca', 'Toluca', '555-300-0033'),
(34, 'Abarrotes Santa Fe', 'Av. Independencia 3434, Cancún', 'Cancún', '555-300-0034'),
(35, 'Abarrotes Los Laureles', 'Blvd. Chapultepec 3535, CDMX', 'CDMX', '555-300-0035'),
(36, 'Abarrotes El Carmen', 'Calle Patria 3636, Monterrey', 'Monterrey', '555-300-0036'),
(37, 'Abarrotes San Nicolás', 'Av. Revolución 3737, León', 'León', '555-300-0037'),
(38, 'Abarrotes La Huerta', 'Blvd. Hidalgo 3838, Guadalajara', 'Guadalajara', '555-300-0038'),
(39, 'Abarrotes Santa Ana', 'Calle Juárez 3939, Mérida', 'Mérida', '555-300-0039'),
(40, 'Abarrotes El Árbol', 'Av. Central 4040, Puebla', 'Puebla', '555-300-0040'),
(41, 'Abarrotes La Esperanza', 'Blvd. Reforma 4141, Cancún', 'Cancún', '555-300-0041'),
(42, 'Abarrotes San Marcos', 'Av. Universidad 4242, CDMX', 'CDMX', '555-300-0042'),
(43, 'Abarrotes La Esperanza', 'Calle Morelos 4343, Monterrey', 'Monterrey', '555-300-0043'),
(44, 'Abarrotes San Francisco', 'Av. Insurgentes 4444, Guadalajara', 'Guadalajara', '555-300-0044'),
(45, 'Abarrotes El Bosque', 'Blvd. Juárez 4545, León', 'León', '555-300-0045'),
(46, 'Abarrotes La Paz', 'Calle Hidalgo 4646, Puebla', 'Puebla', '555-300-0046'),
(47, 'Abarrotes San Luis', 'Av. Revolución 4747, Querétaro', 'Querétaro', '555-300-0047'),
(48, 'Abarrotes Los Cedros', 'Blvd. Central 4848, Tijuana', 'Tijuana', '555-300-0048'),
(49, 'Abarrotes Santa Lucía', 'Calle Independencia 4949, Saltillo', 'Saltillo', '555-300-0049'),
(50, 'Abarrotes El Molino', 'Av. Colosio 5050, Cancún', 'Cancún', '555-300-0050');


-- -----------------------------------------------------
-- Llenar tabla Venta_detalles
-- -----------------------------------------------------
INSERT INTO Ventas_detalles(id_item, id_venta, cantidad, precio_unitario, descuento_producto, subtotal_por_item, Inventario_id_inventario) VALUES
(1, 1, 1, 22.50, 0.00, 22.50, 1),
(2, 2, 2, 15.00, 0.00, 30.00, 2),
(3, 3, 2, 18.00, 0.00, 36.00, 3),
(4, 4, 1, 35.00, 0.20, 28.00, 4),
(5, 5, 3, 13.50, 0.15, 33.57, 5),
(6, 6, 6, 9.50, 0.20, 45.60, 6),
(7, 7, 1, 32.00, 0.00, 32.00, 7),
(8, 8, 4, 48.00, 0.25, 144.00, 8),
(9, 9, 2, 42.00, 0.00, 84.00, 9),
(10, 10, 1, 39.00, 0.00, 39.00, 10),
(11, 11, 6, 12.00, 0.10, 64.80, 11),
(12, 12, 2, 10.50, 0.00, 21.00, 12),
(13, 13, 6, 36.00, 0.20, 172.80, 13),
(14, 14, 1, 18.50, 0.00, 18.50, 14),
(15, 15, 2, 20.00, 0.10, 36.00, 15),
(16, 16, 5, 10.00, 0.00, 50.00, 16),
(17, 17, 3, 13.00, 0.00, 39.00, 17),
(18, 18, 1, 15.00, 0.00, 15.00, 18),
(19, 19, 20, 2.50, 0.00, 50.00, 19),
(20, 20, 6, 7.00, 0.10, 37.80, 20),
(21, 21, 2, 55.00, 0.50, 55.00, 21),
(22, 22, 3, 8.00, 0.33, 69.99, 22),
(23, 23, 5, 48.00, 0.40, 144.00, 23),
(24, 24, 1, 45.00, 0.00, 56.25, 24),
(25, 25, 2, 14.00, 0.00, 28.00, 25),
(26, 26, 3, 32.00, 0.33, 63.99, 26),
(27, 27, 1, 48.00, 0.00, 48.00, 27),
(28, 28, 1, 38.00, 0.00, 38.00, 28),
(29, 29, 4, 6.00, 0.00, 24.00, 29),
(30, 30, 10, 15.00, 0.30, 105.00, 30),
(31, 31, 4, 12.00, 0.00, 48.00, 31),
(32, 32, 2, 42.00, 0.20, 67.20, 32),
(33, 33, 3, 18.00, 0.00, 54.00, 33),
(34, 34, 5, 9.00, 0.10, 40.50, 34),
(35, 35, 3, 16.00, 0.20, 38.40, 35),
(36, 36, 1, 6.50, 0.00, 6.50, 36),
(37, 37, 1, 11.00, 0.00, 11.00, 37),
(38, 38, 2, 23.00, 0.30, 32.20, 38),
(39, 39, 3, 16.00, 0.00, 48.00, 39),
(40, 40, 2, 22.00, 0.00, 44.00, 40),
(41, 41, 1, 95.00, 0.00, 95.00, 41),
(42, 42, 1, 26.00, 0.00, 26.00, 42),
(43, 43, 2, 7.50, 0.00, 15.00, 43),
(44, 44, 1, 28.00, 0.00, 56.00, 44),
(45, 45, 1, 19.00, 0.00, 19.00, 45),
(46, 46, 1, 10.00, 0.00, 10.00, 46),
(47, 47, 3, 30.00, 0.33, 59.99, 47),
(48, 48, 4, 22.00, 0.25, 66.00, 48),
(49, 49, 4, 20.00, 0.30, 56.00, 49),
(50, 50, 1, 12.00, 0.00, 18.00, 50);

-- -----------------------------------------------------
-- Llenar tabla Venta_detalles
-- -----------------------------------------------------
INSERT INTO Ventas_por_anio (id_venta, num_ticket, id_cliente, id_sucursal, fecha, subtotal, descuento_total, impuestos, total_pagar, metodo_pago, id_cajero)
SELECT id_venta, num_ticket, id_cliente, id_sucursal, fecha, subtotal, descuento_total, impuestos, total_pagar, metodo_pago, id_cajero
FROM ventas_ticket;

-- -----------------------------------------------------
-- Sentencias PK Y FK (ALTER)
-- -----------------------------------------------------

alter table Marcas modify column id_marca int primary key;

alter table Categorias modify column id_categoria int primary key;

alter table Productos modify column id_producto int primary key, 
add foreign key (id_marca) references Marcas (id_marca), 
add foreign key (id_categoria) references Categorias (id_categoria);

alter table Sucursales modify column id_sucursal int primary key;

alter table Inventario modify column id_inventario int primary key, 
add foreign key (id_producto) references Productos (id_producto);

alter table Clientes modify column id_cliente int primary key;

alter table Puestos modify column id_puesto int primary key;

alter table Empleados modify column id_empleado int primary key, 
add foreign key (id_puesto) references Puestos (id_puesto), 
add foreign key (id_sucursal) references Sucursales (id_sucursal);

alter table Ventas_ticket modify column id_venta int primary key, 
add foreign key (id_cliente) references Clientes (id_cliente), 
add foreign key (id_sucursal) references Sucursales (id_sucursal), 
add foreign key (id_cajero) references Empleados (id_empleado);

alter table Ventas_detalles modify column id_item int primary key, 
add foreign key (id_venta) references Ventas_ticket (id_venta), 
add foreign key (inventario_id_inventario) references Inventario (id_inventario);

alter table Ventas_por_anio modify column id_venta int not null, 
modify column fecha date not null, add primary key (id_venta, fecha);


-- -----------------------------------------------------
-- Sentencias DML para Marcas
-- -----------------------------------------------------
INSERT INTO Marcas (id_marca, nombre) VALUES (51, 'Panini');
UPDATE Marcas SET nombre = 'Atún Tuny' WHERE id_marca = 34;
SELECT id_marca FROM Marcas WHERE nombre = 'Coca-Cola';

-- -----------------------------------------------------
-- Sentencias DML para Categorias
-- -----------------------------------------------------
SELECT * FROM Categorias WHERE nombre LIKE '%Pan%';
SELECT nombre FROM Categorias WHERE id_categoria = 43;
UPDATE Categorias SET nombre = 'Energéticos (Bebidas)' WHERE id_categoria = 43;

-- -----------------------------------------------------
-- Sentencias DML para Productos
-- -----------------------------------------------------
INSERT INTO Productos (id_producto, nombre, codigo_barras, descripcion, id_marca, id_categoria, unidad_medida, precio_venta, fecha_caducidad, disponibilidad) 
VALUES (51, 'Agua Mineral Perrier', '7501000000511', 'Agua mineral francesa', 46, 16, 'Litro', 28.00, '2027-01-01', 0);
SET SQL_SAFE_UPDATES = 0;  # PAra quitar el modo seguro 
UPDATE Productos SET precio_venta = 20.00 WHERE nombre LIKE '%1L';
SELECT * FROM Productos WHERE nombre LIKE '%1L%';

-- -----------------------------------------------------
-- Sentencias DML para Sucursales
-- -----------------------------------------------------
SELECT * FROM Sucursales WHERE nombre LIKE '%CDMX%';
DELETE FROM Sucursales WHERE id_sucursal = 35;
INSERT INTO Sucursales (id_sucursal, nombre, ubicacion, ciudad ,telefono) VALUES (51, 'Sucursal Los Hermanos', 'Calle 51, Cancún', 'Cancún', '9991234567');

-- -----------------------------------------------------
-- Sentencias DML para Inventario
-- -----------------------------------------------------
INSERT INTO Inventario (id_inventario, id_producto, cantidad_actual, ultima_actualizacion, cantidad_minima, fecha_caducidad, cantidad_maxima) 
VALUES (51, 51, 10.00, '2025-09-20', 20.00, '2027-12-01', 80.00);
UPDATE Inventario SET cantidad_actual = 75 WHERE id_inventario = 2;
SELECT * FROM Inventario WHERE cantidad_actual < cantidad_minima;

-- -----------------------------------------------------
-- Sentencias DML para Clientes
-- -----------------------------------------------------
SELECT * FROM Clientes WHERE fecha_creacion >= '2025-01-01';
UPDATE Clientes SET direccion = 'Av. Insurgentes 222, CDMX' WHERE id_cliente = 1;
INSERT INTO Clientes (id_cliente, nombre, apellido, email, telefono, direccion, fecha_creacion)
VALUES (51, 'Luis', 'Martínez', 'luis.mtz@gmail.com', '5543219876', 'Av. Reforma 111, CDMX', '2025-09-20');

-- -----------------------------------------------------
-- Sentencias DML para Puestos
-- -----------------------------------------------------
UPDATE Puestos SET salario_max = 8000.00 WHERE id_puesto = 6;
INSERT INTO Puestos(id_puesto, nombre, salario_min, salario_max) VALUES (51, 'Encargado de Farmacia', 7000.00, 9000.00);
SELECT * FROM Puestos WHERE salario_min > 8000;

-- -----------------------------------------------------
-- Sentencias DML para Empleados
-- -----------------------------------------------------
UPDATE Empleados SET empleado_activo = 0 WHERE id_empleado = 40;
SELECT nombre, apellido, salario FROM Empleados WHERE empleado_activo = 0;
INSERT INTO Empleados (id_empleado, nombre, apellido, id_turno, id_puesto, email, telefono, salario, id_sucursal, empleado_activo, domicilio, fecha_nacimiento) 
VALUES (51, 'Laura', 'Salinas', 1, 2, 'laura.salinas@gmail.com', '5556789123', 8500.00, 3, 1, 'Av. Hidalgo 202, CDMX', '1998-02-14');

-- -----------------------------------------------------
-- Sentencias DML para ventas_ticket
-- -----------------------------------------------------

INSERT INTO Ventas_ticket (id_venta, num_ticket, id_cliente, id_sucursal, fecha,subtotal, descuento_total, impuestos, total_pagar, metodo_pago, id_cajero)
VALUES (51, 'TCK-0051', 1, 3, '2025-09-21',500.00, 50.00, 72.00, 522.00, 'Tarjeta', 12);
UPDATE Ventas_ticket SET descuento_total = 60.00,total_pagar = 512.00 WHERE id_venta = 1;
SELECT num_ticket, fecha, total_pagar, metodo_pago FROM Ventas_ticket WHERE id_cliente = 1;
SELECT *FROM Ventas_ticket;

-- -----------------------------------------------------
-- Sentencias DML para ventas_detalles
-- -----------------------------------------------------

INSERT INTO Ventas_detalles (id_item, id_venta, cantidad, precio_unitario,descuento_producto, subtotal_por_item, inventario_id_inventario)
VALUES (51, 51, 2, 25.00,0.00, 50.00, 51);
UPDATE Ventas_detalles SET descuento_producto = 5.00,subtotal_por_item = 45.00 WHERE id_item = 51;
DELETE FROM Ventas_detalles WHERE id_item=1;
SELECT *fROM Ventas_detalles;

-- -----------------------------------------------------
-- Sentencias DML para ventas_por_anio
-- -----------------------------------------------------
SELECT id_sucursal, SUM(total_pagar) AS total_vendido FROM Ventas_por_anio WHERE fecha >= '2024-01-01' AND fecha < '2025-01-01' GROUP BY id_sucursal;
SELECT metodo_pago, COUNT(*) AS total_ventas FROM Ventas_por_anio GROUP BY metodo_pago;
DELETE FROM Ventas_por_anio WHERE total_pagar < 50;
SET SQL_SAFE_UPDATES = 0; # Para volver a activar el modo seguro