package app;
import javax.swing.SwingUtilities;
import vista.VentanaPrincipal;
public class Main {
    public static void main(String[] args) {
        // Swing debe construirse en el hilo de eventos.
        SwingUtilities.invokeLater(() -> new VentanaPrincipal().setVisible(true));
    }
}
