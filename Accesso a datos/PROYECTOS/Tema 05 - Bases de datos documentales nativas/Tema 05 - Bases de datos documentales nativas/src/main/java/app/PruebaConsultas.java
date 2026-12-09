package app;
import dao.ProductoXmlDAO;
public class PruebaConsultas {
    public static void main(String[] args) throws Exception {
        var dao=new ProductoXmlDAO();
        dao.listar().forEach(System.out::println);
        System.out.println("Búsqueda:");dao.buscarPorNombre("monitor").forEach(System.out::println);
        System.out.println("Stock bajo:");dao.buscarStockBajo(10).forEach(System.out::println);
    }
}
