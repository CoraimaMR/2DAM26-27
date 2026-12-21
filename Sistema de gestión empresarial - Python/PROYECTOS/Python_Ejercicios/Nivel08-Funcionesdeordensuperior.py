
'''Ejercicio 39
Usa map() para elevar una lista de números al cuadrado.'''
print(f"\n------------ EJERCICIO 39 ------------")
numeros = [1, 2, 3, 4, 5]
cuadrados = list(map(lambda numero: numero ** 2, numeros))
print(f"Cuadrados: {cuadrados}")

'''Ejercicio 40
Usa filter() para obtener los números pares.'''
print(f"\n------------ EJERCICIO 40 ------------")
numeros = [1, 2, 3, 4, 5, 6, 7, 8]
pares = list(filter(lambda numero: numero % 2 == 0, numeros))
print(f"Números pares: {pares}")

'''Ejercicio 41
Usa reduce() para calcular el producto de todos los números de una lista.'''
print(f"\n------------ EJERCICIO 41 ------------")
from functools import reduce

numeros = [1, 2, 3, 4, 5]
producto = reduce(lambda acumulado, numero: acumulado * numero, numeros)
print(f"Producto: {producto}")

'''Ejercicio 42
Usa zip() para unir nombres y notas.'''
print(f"\n------------ EJERCICIO 42 ------------")
nombres = ["Ana", "Luis", "María"]
notas = [8, 6, 9]

for nombre, nota in zip(nombres, notas):
    print(f"{nombre}: {nota}")

'''Ejercicio 43
Usa enumerate() para mostrar una lista numerada.'''
print(f"\n------------ EJERCICIO 43 ------------")
lista = ["Manzana", "Pera", "Plátano"]

for posicion, elemento in enumerate(lista, 1):
    print(f"{posicion}. {elemento}")