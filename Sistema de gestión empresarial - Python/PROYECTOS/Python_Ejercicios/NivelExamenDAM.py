
'''Ejercicio 56
Lee un fichero CSV con alumnos y notas.
Calcula:
•	Nota media
•	Nota máxima
•	Nota mínima'''
print(f"\n------------ EJERCICIO 56 ------------")
import csv

with open("alumnos.csv", "w", newline="", encoding="utf-8") as fichero:
    escritor = csv.writer(fichero)
    escritor.writerow(["nombre", "nota"])
    escritor.writerow(["Ana", 8])
    escritor.writerow(["Luis", 6])
    escritor.writerow(["María", 9])

with open("alumnos.csv", "r", encoding="utf-8") as fichero:
    lector = csv.DictReader(fichero)
    notas = [float(fila["nota"]) for fila in lector]

print(f"Nota media: {sum(notas) / len(notas)}")
print(f"Nota máxima: {max(notas)}")
print(f"Nota mínima: {min(notas)}")

'''Ejercicio 57
Desarrolla un menú CRUD para gestionar productos utilizando listas y diccionarios.'''
print(f"\n------------ EJERCICIO 57 ------------")
productos = []

while True:
    print("\n1. Crear  2. Leer  3. Actualizar  4. Eliminar  5. Salir")
    opcion = input("Selecciona una opción: ")

    if opcion == "1":
        nombre = input("Nombre del producto: ")
        precio = float(input("Precio: "))
        productos.append({"nombre": nombre, "precio": precio})
    elif opcion == "2":
        print(productos)
    elif opcion == "3":
        nombre = input("Nombre del producto a actualizar: ")
        for producto in productos:
            if producto["nombre"] == nombre:
                producto["precio"] = float(input("Nuevo precio: "))
                break
        else:
            print("Producto no encontrado.")
    elif opcion == "4":
        nombre = input("Nombre del producto a eliminar: ")
        for producto in productos:
            if producto["nombre"] == nombre:
                productos.remove(producto)
                break
        else:
            print("Producto no encontrado.")
    elif opcion == "5":
        break

'''Ejercicio 58
Desarrolla una agenda de contactos persistente almacenando los datos en un fichero.'''
print(f"\n------------ EJERCICIO 58 ------------")
import json

archivo_agenda = "agenda.json"
try:
    with open(archivo_agenda, "r", encoding="utf-8") as fichero:
        agenda = json.load(fichero)
except FileNotFoundError:
    agenda = {}

nombre = input("Nombre del contacto: ")
telefono = input("Teléfono: ")
agenda[nombre] = telefono

with open(archivo_agenda, "w", encoding="utf-8") as fichero:
    json.dump(agenda, fichero, ensure_ascii=False, indent=4)

print(agenda)

'''Ejercicio 59
Implementa un sistema de gestión de biblioteca mediante POO.'''
print(f"\n------------ EJERCICIO 59 ------------")
class Libro:
    def __init__(self, titulo, autor):
        self.titulo = titulo
        self.autor = autor
        self.prestado = False

    def prestar(self):
        self.prestado = True

    def devolver(self):
        self.prestado = False

    def mostrar(self):
        estado = "Prestado" if self.prestado else "Disponible"
        print(f"{self.titulo} - {self.autor} - {estado}")

libro = Libro("El Quijote", "Miguel de Cervantes")
libro.mostrar()
libro.prestar()
libro.mostrar()

'''Ejercicio 60
Crea un programa que registre tareas pendientes utilizando:
•	Clases
•	Ficheros
•	Diccionarios
•	Excepciones personalizadas'''
print(f"\n------------ EJERCICIO 60 ------------")
class TareaError(Exception):
    pass

class GestorTareas:
    def __init__(self):
        self.tareas = {}

    def agregar(self, identificador, descripcion):
        if identificador in self.tareas:
            raise TareaError("La tarea ya existe.")
        self.tareas[identificador] = descripcion

    def guardar(self, nombre_fichero):
        with open(nombre_fichero, "w", encoding="utf-8") as fichero:
            for identificador, descripcion in self.tareas.items():
                fichero.write(f"{identificador}:{descripcion}\n")

gestor = GestorTareas()
gestor.agregar(1, "Estudiar Python")
gestor.guardar("tareas.txt")
print("Tarea registrada y guardada.")