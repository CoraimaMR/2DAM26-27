# Tienda Ramiro XML — proyecto base del alumnado
Docente: José Manuel Villar Ferradal · Acceso a Datos (DAM)

## Preparación
- Abrir esta carpeta o su pom.xml en IntelliJ como proyecto Maven. JDK 21 o superior (también el JDK 27 del aula). El compilador apunta a Java 21; dependencia BaseX 13.1. Recargar Maven.
- Con BaseX Server detenido, abrir BaseX GUI. En la barra Command, ejecutar individualmente los comandos siguientes, solo si la base y el usuario no existen. No recrear una base que se quiera conservar.

```text
CREATE DB tienda_ramiro_2_xml
ADD TO catalogo/productos.xml "C:/ruta/documentos/productos.xml"
CREATE USER tienda_app_2 TuClaveElegida
GRANT WRITE ON tienda_ramiro_2_xml TO tienda_app_2
LIST tienda_ramiro_2_xml
SHOW USERS ON tienda_ramiro_2_xml
```

Si la base ya existe, comprobar su documento y permisos. Cerrar GUI, iniciar basexserver.bat con Java 21 o superior y mantenerlo abierto. Probar las credenciales con basexclient.bat. En IntelliJ, configurar BASEX_PASSWORD en cada Run Configuration (o como variable de usuario de Windows y reiniciar IntelliJ). No compartir la contraseña. Si se usan otros nombres, modificar USUARIO en ConexionXML y BBDD en ProductoXmlDAO.

## Trabajo en cinco sesiones (60 minutos cada una)
1. XML y BaseX: importar documentos/productos.xml, ejecutar consultas/ejemplos.xq por separado, comprobar cinco productos.
2. Conexión: TODO 1–3. Ejecutar app.PruebaConexion; debe devolver cinco productos en la base inicial.
3. DAO de lectura: TODO 4 y 7 primero, después TODO 5–6. Ejecutar app.PruebaConsultas; comprobar listado, búsqueda y stock bajo.
4. DAO de escritura: TODO 8–10. Probar insert, update y delete sobre una base de prácticas. Usar variables externas, no concatenar entradas del usuario. Ejecutar app.PruebaCRUD después de completar los tres métodos; puede quedar un registro de prueba si falla antes de la limpieza.
5. Integración: ejecutar app.Main. Comprobar los botones, validaciones, persistencia tras reiniciar y errores de conexión. El XML original del disco no cambia.

## Qué está preparado
Modelo Producto, interfaz Swing, pruebas, XML, consultas de ejemplo, validación, configuración segura de DOM y auxiliares de parámetros. Los TODO lanzan UnsupportedOperationException hasta implementarlos; no simulan operaciones correctas. El botón Probar conexión también llama a listar(), por lo que requiere terminar el DAO de lectura. Para probar únicamente la conexión usar PruebaConexion.

## Comprobaciones
- Listar cinco productos; buscar por nombre sin distinguir mayúsculas; buscar stock inferior a 10.
- Insertar un producto con nombre único, modificar precio y stock, eliminarlo y verificar que desaparece.
- Rechazar nombre vacío, precio negativo y stock negativo; detectar id inexistente.
- Detener el servidor y comprobar que la aplicación muestra un error.
- No subir contraseñas ni configuraciones privadas al repositorio.

Cada actualización XQuery es independiente. max+1 puede reutilizar el identificador máximo eliminado. No se usa JDBC ni Hibernate.
