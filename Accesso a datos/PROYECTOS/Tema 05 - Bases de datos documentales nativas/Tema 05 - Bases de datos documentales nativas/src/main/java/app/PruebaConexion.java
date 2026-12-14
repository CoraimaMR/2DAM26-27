package app;
import dao.ProductoXmlDAO;
public class PruebaConexion {
    public static void main(String[] args) throws Exception {
        ProductoXmlDAO dao = new ProductoXmlDAO();
        System.out.println("Total de productos: " + dao.comprobarConexion());
    }
}
