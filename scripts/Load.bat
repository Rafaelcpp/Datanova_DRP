@echo off
echo === Iniciando importacion masiva en MySQL ===
setlocal enabledelayedexpansion

REM === CONFIGURACIÓN ===
set MYSQL_PATH="C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
set DB_USER=santosVictor
set DB_PASS=admin
set DB_NAME=proyecto_tienda_abarrotes
set TXT_DIR="C:\\ProgramData\\MySQL\\MySQL Server 8.0\\Uploads\\partes_txt"

echo.
echo === Cargando archivos desde: %TXT_DIR% ===

for %%f in (%TXT_DIR%\\*.txt) do (
    echo.
    echo Importando archivo: %%~nxf ...
    %MYSQL_PATH% --user=%DB_USER% --password=%DB_PASS% --database=%DB_NAME% --default-character-set=utf8 --local-infile=1 -e ^
    "LOAD DATA LOCAL INFILE '%%f' INTO TABLE ventas_ticket FIELDS TERMINATED BY '|' LINES TERMINATED BY '\n' (id_venta, num_ticket, id_cliente, id_sucursal, fecha, subtotal, descuento_total, impuestos, total_pagar, metodo_pago, id_cajero);"
)

echo.
echo === Importacion completa de todos los archivos TXT ===
pause
