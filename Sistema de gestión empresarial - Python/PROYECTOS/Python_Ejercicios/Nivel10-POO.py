
'''Ejercicio 49
Crea una clase Alumno con:
•	nombre
•	edad
y un método que muestre la información.'''
print(f"\n------------ EJERCICIO 49 ------------")
class Alumno:
    def __init__(self, nombre, edad):
        self.nombre = nombre
        self.edad = edad

    def mostrar_informacion(self):
        print(f"Nombre: {self.nombre}, Edad: {self.edad}")

alumno = Alumno("Ana", 20)
alumno.mostrar_informacion()

'''Ejercicio 50
Crea una clase CuentaBancaria con:
•	titular
•	saldo
Métodos:
•	ingresar()
•	retirar()
•	mostrar_saldo()'''
print(f"\n------------ EJERCICIO 50 ------------")
class CuentaBancaria:
    def __init__(self, titular, saldo):
        self.titular = titular
        self.saldo = saldo

    def ingresar(self, cantidad):
        self.saldo += cantidad

    def retirar(self, cantidad):
        if cantidad <= self.saldo:
            self.saldo -= cantidad
        else:
            print("Saldo insuficiente.")

    def mostrar_saldo(self):
        print(f"Saldo de {self.titular}: {self.saldo} €")

cuenta = CuentaBancaria("Ana", 100)
cuenta.ingresar(50)
cuenta.retirar(30)
cuenta.mostrar_saldo()

'''Ejercicio 51
Implementa encapsulación usando atributos privados.'''
print(f"\n------------ EJERCICIO 51 ------------")
class Persona:
    def __init__(self, nombre):
        self.__nombre = nombre

    def get_nombre(self):
        return self.__nombre

    def set_nombre(self, nombre):
        self.__nombre = nombre

persona = Persona("Ana")
print(persona.get_nombre())
persona.set_nombre("Luis")
print(persona.get_nombre())

'''Ejercicio 52
Crea una propiedad (@property) para validar la edad.'''
print(f"\n------------ EJERCICIO 52 ------------")
class PersonaEdad:
    def __init__(self, edad):
        self.edad = edad

    @property
    def edad(self):
        return self.__edad

    @edad.setter
    def edad(self, valor):
        if 0 <= valor <= 120:
            self.__edad = valor
        else:
            raise ValueError("La edad debe estar entre 0 y 120.")

persona_edad = PersonaEdad(20)
print(f"Edad válida: {persona_edad.edad}")

'''Ejercicio 53
Crea una clase Empleado y otra Profesor que herede de ella.'''
print(f"\n------------ EJERCICIO 53 ------------")
class Empleado:
    def __init__(self, nombre, salario):
        self.nombre = nombre
        self.salario = salario

class Profesor(Empleado):
    def __init__(self, nombre, salario, asignatura):
        super().__init__(nombre, salario)
        self.asignatura = asignatura

profesor = Profesor("Ana", 2000, "Python")
print(f"Profesor: {profesor.nombre}, Asignatura: {profesor.asignatura}")

'''Ejercicio 54
Sobrecarga __str__() para mostrar información personalizada.'''
print(f"\n------------ EJERCICIO 54 ------------")
class Producto:
    def __init__(self, nombre, precio):
        self.nombre = nombre
        self.precio = precio

    def __str__(self):
        return f"{self.nombre} - {self.precio} €"

producto = Producto("Teclado", 25)
print(producto)

'''Ejercicio 55
Sobrecarga __add__() para sumar dos objetos Punto.'''
print(f"\n------------ EJERCICIO 55 ------------")
class Punto:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __add__(self, otro):
        return Punto(self.x + otro.x, self.y + otro.y)

    def __str__(self):
        return f"Punto({self.x}, {self.y})"

p1 = Punto(2, 3)
p2 = Punto(4, 5)
print(p1 + p2)