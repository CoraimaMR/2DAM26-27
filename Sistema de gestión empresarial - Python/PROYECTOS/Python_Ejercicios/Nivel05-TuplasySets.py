
'''Ejercicio 25
Crea una tupla con los meses del año.
Solicita un número y muestra el mes correspondiente.'''
print(f"\n------------ EJERCICIO 25 ------------")
meses = ("Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio",
         "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre")
numero = int(input("Introduce un número del 1 al 12: "))

if 1 <= numero <= 12:
    print(f"El mes correspondiente es {meses[numero - 1]}")
else:
    print("Error: el número debe estar entre 1 y 12.")

'''Ejercicio 26
Calcula la intersección de dos conjuntos.'''
print(f"\n------------ EJERCICIO 26 ------------")
conjunto1 = {1, 2, 3, 4, 5}
conjunto2 = {4, 5, 6, 7, 8}

print(f"Intersección: {conjunto1 & conjunto2}")

'''Ejercicio 27
Calcula la unión de dos conjuntos.'''
print(f"\n------------ EJERCICIO 27 ------------")
conjunto1 = {1, 2, 3, 4, 5}
conjunto2 = {4, 5, 6, 7, 8}

print(f"Unión: {conjunto1 | conjunto2}")

'''Ejercicio 28
Determina qué elementos están en un conjunto pero no en otro.'''
print(f"\n------------ EJERCICIO 28 ------------")
conjunto1 = {1, 2, 3, 4, 5}
conjunto2 = {4, 5, 6, 7, 8}

print(f"Elementos solo en el primer conjunto: {conjunto1 - conjunto2}")
print(f"Elementos solo en el segundo conjunto: {conjunto2 - conjunto1}")