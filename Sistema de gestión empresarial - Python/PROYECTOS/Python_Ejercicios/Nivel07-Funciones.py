
'''Ejercicio 33
Crea una función que reciba dos números y devuelva el mayor.'''
print(f"\n------------ EJERCICIO 33 ------------")
def mayor(numero1, numero2):
    return max(numero1, numero2)

n1 = int(input("Introduce el primer número: "))
n2 = int(input("Introduce el segundo número: "))
print(f"El mayor es: {mayor(n1, n2)}")

'''Ejercicio 34
Crea una función que determine si un número es primo.'''
print(f"\n------------ EJERCICIO 34 ------------")
def es_primo(numero):
    if numero < 2:
        return False
    for divisor in range(2, int(numero ** 0.5) + 1):
        if numero % divisor == 0:
            return False
    return True

n = int(input("Introduce un número: "))
print(f"{n} es primo: {es_primo(n)}")

'''Ejercicio 35
Crea una función que calcule el área de un círculo.'''
print(f"\n------------ EJERCICIO 35 ------------")
import math

def area_circulo(radio):
    return math.pi * radio ** 2

radio = float(input("Introduce el radio: "))
print(f"El área del círculo es: {area_circulo(radio)}")

'''Ejercicio 36
Crea una función con parámetros opcionales para generar saludos.'''
print(f"\n------------ EJERCICIO 36 ------------")
def generar_saludo(nombre="Usuario", idioma="es"):
    if idioma == "en":
        return f"Hello, {nombre}"
    return f"Hola, {nombre}"

print(generar_saludo())
print(generar_saludo("Ana"))
print(generar_saludo("Ana", "en"))

'''Ejercicio 37
Utiliza *args para sumar una cantidad variable de números.'''
print(f"\n------------ EJERCICIO 37 ------------")
def sumar(*numeros):
    return sum(numeros)

print(f"Suma: {sumar(2, 4, 6, 8)}")

'''Ejercicio 38
Utiliza **kwargs para mostrar información de un estudiante.'''
print(f"\n------------ EJERCICIO 38 ------------")
def mostrar_estudiante(**datos):
    for clave, valor in datos.items():
        print(f"{clave}: {valor}")

mostrar_estudiante(nombre="Ana", edad=20, curso="DAM")