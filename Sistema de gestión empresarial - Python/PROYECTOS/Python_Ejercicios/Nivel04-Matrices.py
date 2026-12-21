
'''Genera una matriz de 4x5 con números enteros. Después:
1.	Muestra la matriz.
2.	Calcula la suma total.
3.	Indica el mayor y el menor elemento.
4.	Cuenta cuántos números pares e impares hay.
5.	Muestra la suma de cada fila.
6.	Muestra la suma de cada columna.
7.	Calcula la media de todos los elementos.'''
print(f"\n------------ MATRICES ------------")
matriz = [
    [1, 2, 3, 4, 5],
    [6, 7, 8, 9, 10],
    [11, 12, 13, 14, 15],
    [16, 17, 18, 19, 20]
]

print("Matriz:")
for fila in matriz:
    print(fila)

suma_total = sum(sum(fila) for fila in matriz)
elementos = [elemento for fila in matriz for elemento in fila]

print(f"Suma total: {suma_total}")
print(f"Mayor: {max(elementos)}")
print(f"Menor: {min(elementos)}")

pares = sum(elemento % 2 == 0 for elemento in elementos)
impares = len(elementos) - pares
print(f"Cantidad de pares: {pares}")
print(f"Cantidad de impares: {impares}")

for i, fila in enumerate(matriz, 1):
    print(f"Suma de la fila {i}: {sum(fila)}")

for i in range(len(matriz[0])):
    suma_columna = sum(fila[i] for fila in matriz)
    print(f"Suma de la columna {i + 1}: {suma_columna}")

print(f"Media: {suma_total / len(elementos)}")