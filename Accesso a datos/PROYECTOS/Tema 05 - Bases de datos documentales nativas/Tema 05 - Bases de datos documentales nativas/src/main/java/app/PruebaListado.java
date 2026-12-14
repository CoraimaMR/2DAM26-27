package app;

import dao.ProductoXmlDAO;
import modelo.Producto;

import java.util.List;

public class PruebaListado {
    public static void main(String[] args) throws Exception{
        ProductoXmlDAO dao = new ProductoXmlDAO();
        List<Producto> productos= dao.listar();
        for (Producto p : productos){
            System.out.println(p);
        }
    }
}