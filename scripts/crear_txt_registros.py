import csv
import random
from datetime import datetime, timedelta


NUM_REGISTROS = 5000000
NOMBRE_ARCHIVO = "ventas_masivas.txt"  
ID_INICIAL_VENTA = 52  # Empieza después del último ID de la tabla 

# Rango de datos
CLIENTE_IDS = list(range(1, 51 + 1))
SUCURSAL_IDS = [i for i in range(1, 50 + 1) if i != 35]
CAJERO_IDS = list(range(1, 51 + 1))
METODOS_PAGO = ["Tarjeta", "Efectivo", "Transferencia"]

FECHA_INICIO = datetime(2023, 1, 1)
FECHA_FIN = datetime(2025, 11, 8)
DIF_DIAS = (FECHA_FIN - FECHA_INICIO).days

def generar_txt_masivo():
    print(f"Iniciando la generación de {NUM_REGISTROS:,} registros TXT...")

    with open(NOMBRE_ARCHIVO, 'w', newline='', encoding='utf-8') as txtfile:
        writer = csv.writer(txtfile, delimiter='|')

        for i in range(NUM_REGISTROS):
            id_venta = ID_INICIAL_VENTA + i
            id_cliente = random.choice(CLIENTE_IDS)
            id_sucursal = random.choice(SUCURSAL_IDS)
            id_cajero = random.choice(CAJERO_IDS)
            metodo_pago = random.choice(METODOS_PAGO)

            dias_aleatorios = random.randint(0, DIF_DIAS)
            fecha_venta = (FECHA_INICIO + timedelta(days=dias_aleatorios)).strftime('%Y-%m-%d')

            subtotal = round(random.uniform(50.00, 5000.00), 2)
            descuento_total = round(subtotal * random.uniform(0.00, 0.15), 2)
            impuestos = round((subtotal - descuento_total) * 0.16, 2)
            total_pagar = round(subtotal - descuento_total + impuestos, 2)
            num_ticket = f"TCKT-{id_venta:05d}"

            writer.writerow([
                id_venta, num_ticket, id_cliente, id_sucursal,
                fecha_venta, subtotal, descuento_total, impuestos,
                total_pagar, metodo_pago, id_cajero
            ])

    print(f"\nArchivo TXT generado correctamente: {NOMBRE_ARCHIVO}")

if __name__ == "__main__":
    generar_txt_masivo()
