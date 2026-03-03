SELECT * FROM proyecto_tienda_abarrotes.ventas_ticket;

# Para generar el error
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ventas_masivas.txt'
INTO TABLE ventas_ticket
FIELDS TERMINATED BY '|';

# Después de ejecutar el .bat, verificar que los  5 millones de registros están en la tabla
SELECT COUNT(*)
FROM ventas_ticket;

