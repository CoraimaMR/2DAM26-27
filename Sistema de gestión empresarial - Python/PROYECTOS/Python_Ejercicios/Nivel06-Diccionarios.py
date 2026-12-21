
'''Crea un diccionario con:
nombre
edad
ciudad
y muestra sus valores.'''
print(f"\n------------ EJERCICIO 29 ------------")
persona = {
    "nombre": "Ana",
    "edad": 20,
    "ciudad": "Madrid"
}

for valor in persona.values():
    print(valor)

'''Ejercicio 30
Cuenta cuántas veces aparece cada palabra en una frase.'''
print(f"\n------------ EJERCICIO 30 ------------")
frase = input("Introduce una frase: ")
palabras = frase.lower().split()
conteo = {}

for palabra in palabras:
    conteo[palabra] = conteo.get(palabra, 0) + 1

print(conteo)

'''Ejercicio 31
Crea una agenda telefónica utilizando diccionarios.'''
print(f"\n------------ EJERCICIO 31 ------------")
agenda = {
    "Ana": "600111222",
    "Luis": "611223344",
    "María": "622334455"
}
print(agenda)

'''Ejercicio 32
Permite consultar un contacto introduciendo su nombre.'''
print(f"\n------------ EJERCICIO 32 ------------")
agenda = {
    "Ana": "600111222",
    "Luis": "611223344",
    "María": "622334455"
}
nombre = input("Introduce el nombre del contacto: ")

if nombre in agenda:
    print(f"Teléfono de {nombre}: {agenda[nombre]}")
else:
    print("El contacto no existe.")