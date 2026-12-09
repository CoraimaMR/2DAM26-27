package app;
import dao.ProductoXmlDAO;
public class PruebaConexion {
    public static void main(String[] args) throws Exception {
        System.out.println("Total de productos: "+new ProductoXmlDAO().comprobarConexion());
    }
}
