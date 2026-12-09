package modelo;
import java.math.BigDecimal;
/** Representación Java de un nodo producto. */
public record Producto(int id, String nombre, BigDecimal precio, int stock) {}
