import os


ARCHIVO_ORIGINAL = r"C:\ProgramData\MySQL\MySQL Server 8.0\Uploads\ventas_masivas.txt"
LINEAS_POR_ARCHIVO = 100000   # cantidad de líneas por fragmento 
CARPETA_SALIDA = r"C:\ProgramData\MySQL\MySQL Server 8.0\Uploads\partes_txt"

#os.makedirs(CARPETA_SALIDA, exist_ok=True)

def dividir_archivo():
    print(f"Dividiendo '{ARCHIVO_ORIGINAL}' en fragmentos de {LINEAS_POR_ARCHIVO:,} líneas...")

    with open(ARCHIVO_ORIGINAL, 'r', encoding='utf-8') as f:
        encabezado = f.readline()  # guarda la primera línea (cabecera)
        parte = 1
        lineas = []

        for i, linea in enumerate(f, start=1):
            lineas.append(linea)
            if i % LINEAS_POR_ARCHIVO == 0:
                nombre_salida = os.path.join(CARPETA_SALIDA, f"ventas_parte_{parte}.txt")
                with open(nombre_salida, 'w', encoding='utf-8') as salida:
                    salida.write(encabezado)
                    salida.writelines(lineas)
                print(f"Generado: {nombre_salida}")
                lineas = []
                parte += 1

        # Última parte (si quedó algo pendiente)
        if lineas:
            nombre_salida = os.path.join(CARPETA_SALIDA, f"ventas_parte_{parte}.txt")
            with open(nombre_salida, 'w', encoding='utf-8') as salida:
                salida.write(encabezado)
                salida.writelines(lineas)
            print(f"Generado: {nombre_salida}")

    print("\nDivisión completada.")

if __name__ == "__main__":
    dividir_archivo()
