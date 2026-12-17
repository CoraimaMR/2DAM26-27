package dao;

import conexion.ConexionXML;
import modelo.Producto;
import org.basex.api.client.ClientSession;
import org.basex.api.client.ClientQuery;
import java.io.*;
import java.math.BigDecimal;
import java.util.*;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.XMLConstants;
import org.w3c.dom.*;
import org.xml.sax.InputSource;

/** Acceso a datos XML: consultas, transformación y escritura. */
public class ProductoXmlDAO {
    private static final String BBDD = "tienda_ramiro_xml";
    private static final String DOCUMENTO = "catalogo/productos.xml";
    private static final String RUTA = "db:get('" + BBDD + "','" + DOCUMENTO + "')/productos";

    // Cada parámetro contiene el nombre, valor y tipo XQuery.
    private record Param(String nombre, String valor, String tipo) {}
    private static Param texto(String n, String v) { return new Param(n, v, "xs:string"); }
    private static Param entero(String n, int v) { return new Param(n, Integer.toString(v), "xs:integer"); }
    private Param precio(Producto p) { return new Param("precio", p.precio().toPlainString(), "xs:decimal"); }

    private String ejecutar(String xquery, Param... parametros) throws IOException {
        // TODO 2: abrir una sesión y una ClientQuery con try-with-resources.
        // Recorrer los parámetros y vincular cada uno mediante bind(nombre, valor, tipo).
        // Ejecutar la consulta y devolver el resultado textual.
        try(ClientSession sesion =  ConexionXML.abrir();
            ClientQuery consulta = sesion.query(xquery)){
            for (Param p: parametros){
                consulta.bind(
                        p.nombre(),
                        p.valor(),
                        p.tipo()
                );
            }
            return consulta.execute();
        }
    }

    public int comprobarConexion() throws IOException {
        // TODO 3: construir una consulta count() sobre RUTA y sus productos.
        // Ejecutarla y convertir el resultado a int.
        String xquery = "count(" + RUTA + "/producto)";
        String resultado = ejecutar(xquery);
        return Integer.parseInt(resultado.trim());
    }

    public List<Producto> listar() throws IOException {
        // TODO 4: seleccionar los nodos producto de RUTA.
        // Envolver el resultado en un único elemento productos mediante XQuery.
        // Ejecutar y transformar el XML con convertirProductos.
        String xquery = "<productos>{" + RUTA + "/producto" + "}</productos>";
        String xml = ejecutar(xquery);
        return convertirProductos(xml);
    }

    public List<Producto> buscarPorNombre(String nombre) throws IOException {
        // TODO 5: declarar $nombre como variable externa xs:string.
        // Filtrar con contains y lower-case; envolver en productos.
        // Vincular el parámetro con texto() y transformar el resultado.
        throw new UnsupportedOperationException("TODO 5: buscar nombre");
    }

    public List<Producto> buscarStockBajo(int limite) throws IOException {
        // TODO 6: declarar $limite como variable externa xs:integer.
        // Usar FLWOR: recorrer productos, filtrar stock inferior al límite,
        // ordenar por stock numérico y devolver los nodos dentro de productos.
        throw new UnsupportedOperationException("TODO 6: stock bajo");
    }

    private List<Producto> convertirProductos(String xml) throws IOException {
        try {
            // Configuración de seguridad del analizador DOM ya preparada.
            var fabrica = DocumentBuilderFactory.newInstance();
            fabrica.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true);
            fabrica.setAttribute(XMLConstants.ACCESS_EXTERNAL_DTD, "");
            fabrica.setAttribute(XMLConstants.ACCESS_EXTERNAL_SCHEMA, "");
            fabrica.setExpandEntityReferences(false);
            // TODO 7: obtener los nodos producto, recorrerlos y crear una lista.
            // Leer el atributo id y los elementos nombre, precio y stock.
            // Usar valor(), Integer.parseInt y BigDecimal; devolver la lista.
            Document doc = fabrica.newDocumentBuilder().parse(new InputSource(new StringReader(xml)));
            NodeList nodos = doc.getElementsByTagName("producto");
            List<Producto> productos = new ArrayList<>();
            for (int i = 0;  i< nodos.getLength(); i++){
                Element elemento = (Element) nodos.item(i);
                int id = Integer.parseInt(elemento.getAttribute("id"));
                String nombre = valor(elemento, "nombre");
                BigDecimal precio = new BigDecimal(valor(elemento, "precio"));
                int stock = Integer.parseInt(valor(elemento, "stock"));
                Producto producto = new Producto(id, nombre,precio,stock);
                productos.add(producto);
            }
            return productos;
        } catch (Exception e) {
            throw new IOException("Error interpretando XML", e);
        }
    }

    private String valor(Element e, String etiqueta) {
        Node n = e.getElementsByTagName(etiqueta).item(0);
        if (n == null) throw new IllegalArgumentException("Falta el elemento " + etiqueta);
        return n.getTextContent();
    }

    public void insertar(Producto p) throws IOException {
        // TODO 8: validar el producto y declarar las variables externas.
        // Calcular id como máximo existente + 1 (o 1 si no hay productos).
        // Construir el nodo producto e insertarlo en la raíz con insert node.
        // Vincular nombre, precio y stock y ejecutar la actualización.
        throw new UnsupportedOperationException("TODO 8: insertar");
    }

    public void actualizar(Producto p) throws IOException {
        // TODO 9: validar y declarar id, nombre, precio y stock externos.
        // Localizar el producto por id; exigir exactamente una coincidencia.
        // Sustituir el nodo con replace node, conservando el id; si no, error().
        throw new UnsupportedOperationException("TODO 9: actualizar");
    }

    public void eliminar(int id) throws IOException {
        // TODO 10: declarar id externo, localizar el nodo y comprobar unicidad.
        // Usar delete node si existe exactamente uno; si no, error().
        throw new UnsupportedOperationException("TODO 10: eliminar");
    }

    private void validarProducto(Producto p) {
        if (p == null || p.nombre() == null || p.nombre().isBlank())
            throw new IllegalArgumentException("Nombre obligatorio");
        if (p.precio() == null || p.precio().signum() < 0)
            throw new IllegalArgumentException("Precio no válido");
        if (p.stock() < 0) throw new IllegalArgumentException("Stock no válido");
    }
}
