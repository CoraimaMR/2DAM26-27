package app;
import dao.ProductoXmlDAO;
import modelo.Producto;
import java.math.BigDecimal;
import java.util.UUID;
public class PruebaCRUD {
    public static void main(String[] args) throws Exception {
        var dao=new ProductoXmlDAO();String nombre="Prueba-"+UUID.randomUUID();
        dao.insertar(new Producto(0,nombre,new BigDecimal("10.50"),4));
        var p=dao.buscarPorNombre(nombre).getFirst();
        try {
            dao.actualizar(new Producto(p.id(),nombre,new BigDecimal("12.50"),8));
            var actualizado=dao.buscarPorNombre(nombre).getFirst();
            if(actualizado.stock()!=8 || actualizado.precio().compareTo(new BigDecimal("12.50"))!=0)throw new AssertionError("Actualización incorrecta");
        } finally {dao.eliminar(p.id());}
        if(!dao.buscarPorNombre(nombre).isEmpty())throw new AssertionError("Eliminación incorrecta");
        System.out.println("CRUD correcto");
    }
}
