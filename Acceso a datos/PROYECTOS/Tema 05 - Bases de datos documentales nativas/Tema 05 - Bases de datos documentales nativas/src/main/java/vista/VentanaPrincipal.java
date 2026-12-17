package vista;
import dao.ProductoXmlDAO;
import modelo.Producto;
import javax.swing.*;
import javax.swing.table.DefaultTableModel;
import java.awt.*;
import java.math.BigDecimal;
import java.util.List;

/** Interfaz Swing: delega la persistencia en el DAO. */
public class VentanaPrincipal extends JFrame {
    private final ProductoXmlDAO dao=new ProductoXmlDAO();
    private final DefaultTableModel modelo=new DefaultTableModel(new Object[]{"ID","Nombre","Precio","Stock"},0) {
        @Override public boolean isCellEditable(int r,int c){return false;}
    };
    private final JTable tabla=new JTable(modelo);
    private final JTextField buscar=new JTextField(20);
    private final JLabel estado=new JLabel("Conexión sin comprobar");
    private final JPanel controles=new JPanel(new FlowLayout(FlowLayout.LEFT));
    public VentanaPrincipal(){
        super("Tienda Ramiro — BaseX XML");
        setDefaultCloseOperation(EXIT_ON_CLOSE); setSize(950,520); setLocationRelativeTo(null);
        tabla.setSelectionMode(ListSelectionModel.SINGLE_SELECTION);
        tabla.setAutoCreateRowSorter(true);
        boton("Probar conexión",()->ejecutar(()->{dao.comprobarConexion();return dao.listar();}));
        boton("Recargar",()->ejecutar(dao::listar));
        controles.add(buscar);
        boton("Buscar",()->{String n=buscar.getText().trim();ejecutar(()->dao.buscarPorNombre(n));});
        boton("Stock bajo (<10)",()->ejecutar(()->dao.buscarStockBajo(10)));
        boton("Nuevo",()->formulario(null)); boton("Editar",()->{Producto p=seleccionado();if(p!=null)formulario(p);});
        boton("Eliminar",this::eliminar);
        add(controles,BorderLayout.NORTH);add(new JScrollPane(tabla),BorderLayout.CENTER);add(estado,BorderLayout.SOUTH);
    }
    private void boton(String titulo,Runnable accion){JButton b=new JButton(titulo);b.addActionListener(e->accion.run());controles.add(b);}
    // Las operaciones de red se ejecutan fuera del hilo gráfico.
    @FunctionalInterface private interface Operacion {List<Producto> ejecutar() throws Exception;}
    private void ejecutar(Operacion op){
        for(Component c:controles.getComponents())c.setEnabled(false);
        estado.setText("Consultando BaseX...");
        new SwingWorker<List<Producto>,Void>(){
            @Override protected List<Producto> doInBackground() throws Exception{return op.ejecutar();}
            @Override protected void done(){
                try{List<Producto> lista=get();modelo.setRowCount(0);for(Producto p:lista)modelo.addRow(new Object[]{p.id(),p.nombre(),p.precio(),p.stock()});estado.setText("BaseX: operación correcta · "+lista.size()+" productos");}
                catch(Exception e){Throwable causa=e.getCause()==null?e:e.getCause();estado.setText("Error de operación");error(causa.getMessage());}
                finally{for(Component c:controles.getComponents())c.setEnabled(true);}
            }
        }.execute();
    }
    private Producto seleccionado(){
        int fila=tabla.getSelectedRow();if(fila<0){error("Selecciona un producto");return null;}
        int r=tabla.convertRowIndexToModel(fila);
        return new Producto((Integer)modelo.getValueAt(r,0),(String)modelo.getValueAt(r,1),(BigDecimal)modelo.getValueAt(r,2),(Integer)modelo.getValueAt(r,3));
    }
    private void formulario(Producto anterior){
        JTextField nombre=new JTextField(anterior==null?"":anterior.nombre());
        JTextField precio=new JTextField(anterior==null?"":anterior.precio().toPlainString());
        JTextField stock=new JTextField(anterior==null?"":Integer.toString(anterior.stock()));
        if(JOptionPane.showConfirmDialog(this,new Object[]{"Nombre",nombre,"Precio",precio,"Stock",stock},anterior==null?"Nuevo producto":"Editar producto",JOptionPane.OK_CANCEL_OPTION)!=JOptionPane.OK_OPTION)return;
        try{
            Producto p=new Producto(anterior==null?0:anterior.id(),nombre.getText().trim(),new BigDecimal(precio.getText().trim().replace(',','.')),Integer.parseInt(stock.getText().trim()));
            ejecutar(()->{if(anterior==null)dao.insertar(p);else dao.actualizar(p);return dao.listar();});
        }catch(NumberFormatException e){error("Introduce un precio y un stock numéricos");}
    }
    private void eliminar(){Producto p=seleccionado();if(p!=null && JOptionPane.showConfirmDialog(this,"¿Eliminar "+p.nombre()+"?","Confirmar",JOptionPane.YES_NO_OPTION)==JOptionPane.YES_OPTION)ejecutar(()->{dao.eliminar(p.id());return dao.listar();});}
    private void error(String mensaje){JOptionPane.showMessageDialog(this,mensaje,"Error",JOptionPane.ERROR_MESSAGE);}
}
