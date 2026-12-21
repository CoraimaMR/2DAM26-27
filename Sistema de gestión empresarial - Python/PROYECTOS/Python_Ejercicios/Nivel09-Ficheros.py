
'''Ejercicio 44
Crea un fichero llamado:
notas.txt
y guarda varias líneas de texto.'''
print(f"\n------------ EJERCICIO 44 ------------")
with open("notas.txt", "w", encoding="utf-8") as fichero:
    fichero.write("Primera nota\n")
    fichero.write("Segunda nota\n")
    fichero.write("Tercera nota\n")
print("El fichero notas.txt ha sido creado.")

'''Ejercicio 45
Lee el fichero anterior y muestra su contenido.'''
print(f"\n------------ EJERCICIO 45 ------------")
with open("notas.txt", "r", encoding="utf-8") as fichero:
    contenido = fichero.read()
print(contenido)

'''Ejercicio 46
Cuenta cuántas líneas tiene un fichero.'''
print(f"\n------------ EJERCICIO 46 ------------")
with open("notas.txt", "r", encoding="utf-8") as fichero:
    lineas = fichero.readlines()
print(f"El fichero tiene {len(lineas)} líneas.")

'''Ejercicio 47
Cuenta cuántas palabras contiene un fichero.'''
print(f"\n------------ EJERCICIO 47 ------------")
with open("notas.txt", "r", encoding="utf-8") as fichero:
    palabras = fichero.read().split()
print(f"El fichero tiene {len(palabras)} palabras.")

'''Ejercicio 48
Cuenta cuántas veces aparece una palabra determinada en un fichero.'''
print(f"\n------------ EJERCICIO 48 ------------")
palabra_buscada = input("Introduce la palabra a buscar: ").lower()

with open("notas.txt", "r", encoding="utf-8") as fichero:
    palabras = fichero.read().lower().split()

cantidad = palabras.count(palabra_buscada)
print(f"La palabra '{palabra_buscada}' aparece {cantidad} veces.")