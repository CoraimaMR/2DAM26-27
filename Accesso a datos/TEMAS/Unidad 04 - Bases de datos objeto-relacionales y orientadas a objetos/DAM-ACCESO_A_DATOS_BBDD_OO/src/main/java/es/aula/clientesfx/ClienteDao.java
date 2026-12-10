package es.aula.clientesfx;

import java.sql.*;
import java.util.*;

/**
 * Clase DAO encargada del acceso a la base de datos
 * objeto-relacional de PostgreSQL.
 *
 * Implementa las operaciones definidas en ClienteRepository.
 *
 * Su objetivo es aislar las sentencias SQL y las particularidades
 * de PostgreSQL del resto de la aplicación.
 */
public final class ClienteDao implements ClienteRepository {

    /*
     * Consulta SELECT común para recuperar los clientes.
     *
     * Al declararla como static final, podemos reutilizarla
     * y evitamos que su valor pueda modificarse.
     *
     * Accedemos individualmente a los atributos del tipo
     * compuesto direccion mediante (direccion).atributo.
     *
     * Utilizamos AS para asignar alias a las columnas.
     *
     * Convertimos las preferencias JSONB a texto mediante
     * ::text para poder recuperarlas como String en Java.
     */
    private static final String SELECT = """
            SELECT id,nombre,email,(direccion).calle AS calle,
                   (direccion).ciudad AS ciudad,
                   (direccion).codigo_postal AS cp,
                   telefonos,preferencias::text AS preferencias
            FROM public.cliente
            """;


    // =====================================================
    // 1. LISTAR CLIENTES
    // =====================================================

    /**
     * Recupera los clientes almacenados en PostgreSQL.
     *
     * Si ciudad es null, recupera todos los clientes.
     * Si contiene un valor, filtra los clientes por ciudad.
     *
     * @param ciudad Ciudad por la que queremos filtrar.
     * @return Lista de objetos Cliente.
     * @throws SQLException Si se produce un error SQL.
     */
    @Override
    public List<Cliente> listar(String ciudad) throws SQLException {

        /*
         * Construimos la consulta utilizando un operador ternario.
         *
         * Si ciudad es null, no añadimos ninguna condición.
         * En caso contrario, añadimos una cláusula WHERE.
         *
         * Finalmente, ordenamos los resultados por identificador.
         */
        String sql = SELECT
                + (ciudad == null
                ? ""
                : " WHERE (direccion).ciudad = ?")
                + " ORDER BY id";

        // Creamos una lista vacía para almacenar los clientes.
        List<Cliente> clientes = new ArrayList<>();

        /*
         * Abrimos la conexión y preparamos la consulta.
         *
         * try-with-resources cerrará automáticamente
         * la conexión y el PreparedStatement.
         */
        try (Connection con = Conexion.abrir();
             PreparedStatement ps = con.prepareStatement(sql)) {

            /*
             * Solo asignamos el parámetro si la consulta
             * contiene la condición WHERE.
             *
             * Los parámetros JDBC comienzan en la posición 1.
             */
            if (ciudad != null) {
                ps.setString(1, ciudad);
            }

            /*
             * Ejecutamos la consulta SELECT.
             *
             * executeQuery() devuelve un ResultSet
             * con las filas recuperadas de PostgreSQL.
             */
            try (ResultSet resultado = ps.executeQuery()) {

                /*
                 * next() desplaza el cursor a la siguiente fila.
                 *
                 * Mientras existan registros, construiremos
                 * un objeto Cliente por cada fila recuperada.
                 */
                while (resultado.next()) {

                    // =====================================
                    // 1.1. RECUPERAR EL TIPO COMPUESTO
                    // =====================================

                    /*
                     * La columna direccion de PostgreSQL
                     * es de tipo direccion_tipo.
                     *
                     * Contiene tres atributos:
                     *
                     * - calle
                     * - ciudad
                     * - codigo_postal
                     *
                     * Recuperamos cada atributo utilizando
                     * los alias definidos en el SELECT.
                     *
                     * Con ellos construimos un objeto
                     * Direccion de Java.
                     */
                    Direccion direccion = new Direccion(
                            resultado.getString("calle"),
                            resultado.getString("ciudad"),
                            resultado.getString("cp")
                    );


                    // =====================================
                    // 1.2. RECUPERAR EL ARRAY DE TELÉFONOS
                    // =====================================

                    /*
                     * La columna telefonos es de tipo text[]
                     * en PostgreSQL.
                     *
                     * JDBC representa los arrays SQL mediante
                     * la interfaz java.sql.Array.
                     */
                    java.sql.Array arraySql =
                            resultado.getArray("telefonos");

                    /*
                     * Creamos una lista Java donde almacenaremos
                     * los teléfonos recuperados de PostgreSQL.
                     */
                    List<String> telefonos = new ArrayList<>();

                    // Comprobamos que el array SQL no sea null.
                    if (arraySql != null) {

                        try {

                            /*
                             * getArray() devuelve el contenido
                             * del array SQL como Object.
                             *
                             * Como los elementos son cadenas,
                             * realizamos un casting a String[].
                             */
                            String[] valores =
                                    (String[]) arraySql.getArray();

                            /*
                             * Arrays.asList() convierte el array
                             * en una lista de tamaño fijo.
                             *
                             * addAll() copia sus elementos
                             * a nuestra ArrayList telefonos.
                             */
                            telefonos.addAll(
                                    Arrays.asList(valores)
                            );

                        } finally {

                            /*
                             * Liberamos los recursos asociados
                             * al array SQL.
                             *
                             * finally se ejecuta aunque se
                             * produzca una excepción.
                             */
                            arraySql.free();
                        }
                    }


                    // =====================================
                    // 1.3. RECUPERAR LAS PREFERENCIAS JSONB
                    // =====================================

                    /*
                     * En PostgreSQL las preferencias se
                     * almacenan mediante el tipo JSONB.
                     *
                     * En nuestro modelo Java se representan
                     * mediante un String que contiene JSON.
                     *
                     * En el SELECT hemos utilizado:
                     *
                     * preferencias::text AS preferencias
                     *
                     * Por tanto, podemos recuperar el valor
                     * utilizando getString().
                     */
                    String preferencias =
                            resultado.getString("preferencias");


                    // =====================================
                    // 1.4. CONSTRUIR EL OBJETO CLIENTE
                    // =====================================

                    /*
                     * Ya disponemos de todos los datos
                     * necesarios para construir el cliente:
                     *
                     * - Identificador.
                     * - Nombre.
                     * - Email.
                     * - Objeto Direccion.
                     * - Lista de teléfonos.
                     * - Preferencias JSON.
                     */
                    Cliente cliente = new Cliente(
                            resultado.getLong("id"),
                            resultado.getString("nombre"),
                            resultado.getString("email"),
                            direccion,
                            telefonos,
                            preferencias
                    );

                    /*
                     * Añadimos el objeto construido a la lista.
                     *
                     * En la siguiente iteración se construirá
                     * otro objeto Cliente.
                     */
                    clientes.add(cliente);
                }
            }
        }

        /*
         * Devolvemos todos los clientes recuperados.
         *
         * Si no encontramos registros, devolveremos
         * una lista vacía, no null.
         */
        return clientes;
    }


    // =====================================================
    // 2. INSERTAR CLIENTE
    // =====================================================

    /**
     * Inserta un nuevo cliente en PostgreSQL.
     *
     * @param cliente Objeto Cliente que queremos almacenar.
     * @return Identificador generado por PostgreSQL.
     * @throws SQLException Si se produce un error SQL.
     */
    @Override
    public long insertar(Cliente cliente) throws SQLException {

        /*
         * Construimos una sentencia INSERT parametrizada.
         *
         * Aunque insertamos cinco columnas, necesitamos
         * siete parámetros porque la dirección contiene
         * tres atributos.
         *
         * ROW(?, ?, ?) construye un registro compuesto.
         *
         * ::public.direccion_tipo convierte ese registro
         * al tipo compuesto definido en PostgreSQL.
         *
         * ::jsonb convierte el texto recibido a JSONB.
         *
         * RETURNING id permite recuperar el identificador
         * generado al insertar el cliente.
         */
        String sql = """
                INSERT INTO public.cliente (
                    nombre,
                    email,
                    direccion,
                    telefonos,
                    preferencias
                ) VALUES (
                    ?,
                    ?,
                    ROW(?, ?, ?)::public.direccion_tipo,
                    ?,
                    ?::jsonb
                )
                RETURNING id
                """;

        // Abrimos la conexión y preparamos la sentencia SQL.
        try (Connection conexion = Conexion.abrir();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            // Parámetro 1: nombre del cliente.
            ps.setString(1, cliente.nombre());

            // Parámetro 2: correo electrónico.
            ps.setString(2, cliente.email());

            /*
             * Parámetros 3, 4 y 5.
             *
             * Accedemos al objeto Direccion contenido
             * dentro del objeto Cliente.
             *
             * PostgreSQL utilizará estos valores para
             * construir el tipo compuesto direccion_tipo.
             */
            ps.setString(3, cliente.direccion().calle());
            ps.setString(4, cliente.direccion().ciudad());
            ps.setString(5, cliente.direccion().codigoPostal());

            /*
             * Convertimos la lista de teléfonos de Java
             * en un array compatible con PostgreSQL.
             *
             * toArray() convierte List<String> en un array.
             *
             * createArrayOf() construye un array SQL
             * cuyos elementos son de tipo text.
             */
            java.sql.Array arraySql =
                    conexion.createArrayOf(
                            "text",
                            cliente.telefonos().toArray()
                    );

            try {

                // Parámetro 6: array SQL de teléfonos.
                ps.setArray(6, arraySql);

                /*
                 * Parámetro 7: preferencias del cliente.
                 *
                 * Enviamos el documento JSON como String.
                 * PostgreSQL lo convertirá a JSONB.
                 */
                ps.setString(7, cliente.preferenciasJson());

                /*
                 * Ejecutamos la inserción mediante executeQuery().
                 *
                 * Normalmente un INSERT utiliza executeUpdate(),
                 * pero en este caso RETURNING id devuelve
                 * un conjunto de resultados.
                 */
                try (ResultSet resultado = ps.executeQuery()) {

                    /*
                     * Desplazamos el cursor a la primera fila.
                     *
                     * Si no existe ninguna fila, significa
                     * que no hemos obtenido el identificador.
                     */
                    if (!resultado.next()) {

                        throw new SQLException(
                                "INSERT no hay identificador"
                        );
                    }

                    /*
                     * Recuperamos el identificador generado.
                     *
                     * getLong(1) recupera la primera columna
                     * del ResultSet como un long de Java.
                     *
                     * También podríamos utilizar:
                     *
                     * resultado.getLong("id")
                     */
                    return resultado.getLong(1);
                }

            } finally {

                /*
                 * Liberamos el array SQL incluso si
                 * se produce un error durante la inserción.
                 */
                arraySql.free();
            }
        }
    }


    // =====================================================
    // 3. ACTUALIZAR CONTACTO
    // =====================================================

    /**
     * Actualiza el correo electrónico y los teléfonos
     * de un cliente existente.
     *
     * No modifica su nombre, dirección ni preferencias.
     *
     * @param id Identificador del cliente.
     * @param email Nuevo correo electrónico.
     * @param telefonos Nueva lista de teléfonos.
     * @return true si se ha actualizado una fila.
     * @throws SQLException Si se produce un error SQL.
     */
    @Override
    public boolean actualizarContacto(
            long id,
            String email,
            List<String> telefonos
    ) throws SQLException {

        /*
         * Construimos una sentencia UPDATE.
         *
         * SET indica las columnas que queremos modificar.
         *
         * WHERE identifica el cliente concreto.
         *
         * Si no utilizásemos WHERE, modificaríamos
         * todos los clientes de la tabla.
         */
        String sql = """
                UPDATE public.cliente
                SET email = ?,
                    telefonos = ?
                WHERE id = ?
                """;

        // Abrimos la conexión y preparamos el UPDATE.
        try (Connection conexion = Conexion.abrir();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            /*
             * Convertimos la lista Java de teléfonos
             * en un array SQL de tipo text[].
             */
            java.sql.Array arraySql =
                    conexion.createArrayOf(
                            "text",
                            telefonos.toArray()
                    );

            try {

                // Parámetro 1: nuevo correo electrónico.
                ps.setString(1, email);

                // Parámetro 2: nuevo array de teléfonos.
                ps.setArray(2, arraySql);

                // Parámetro 3: identificador del cliente.
                ps.setLong(3, id);

                /*
                 * executeUpdate() ejecuta la sentencia UPDATE
                 * y devuelve el número de filas afectadas.
                 *
                 * Si devuelve 1, se ha actualizado un cliente.
                 *
                 * Si devuelve 0, no se ha encontrado
                 * ningún cliente con ese identificador.
                 */
                int filas = ps.executeUpdate();

                /*
                 * Evaluamos una expresión booleana.
                 *
                 * Si filas es igual a 1, devolvemos true.
                 * En caso contrario, devolvemos false.
                 */
                return filas == 1;

            } finally {

                // Liberamos los recursos del array SQL.
                arraySql.free();
            }
        }
    }


    // =====================================================
    // 4. ELIMINAR CLIENTE
    // =====================================================

    /**
     * Elimina un cliente utilizando su identificador.
     *
     * @param id Identificador del cliente que se eliminará.
     * @return true si se ha eliminado una fila.
     * @throws SQLException Si se produce un error SQL.
     */
    @Override
    public boolean eliminar(long id) throws SQLException {

        /*
         * Abrimos la conexión y preparamos un DELETE.
         *
         * La condición WHERE garantiza que únicamente
         * se intente eliminar el cliente indicado.
         */
        try (Connection c = Conexion.abrir();
             PreparedStatement ps = c.prepareStatement(
                     "DELETE FROM public.cliente WHERE id=?"
             )) {

            /*
             * Asignamos el identificador al parámetro.
             *
             * Utilizamos setLong() porque el ID es
             * de tipo BIGINT en PostgreSQL.
             */
            ps.setLong(1, id);

            /*
             * Ejecutamos el DELETE.
             *
             * executeUpdate() devuelve el número
             * de filas eliminadas.
             *
             * Comparamos directamente el resultado con 1.
             */
            return ps.executeUpdate() == 1;
        }
    }


    // =====================================================
    // 5. CAMBIAR CIUDAD MEDIANTE UN PROCEDIMIENTO
    // =====================================================

    /**
     * Ejecuta el procedimiento almacenado cambiar_ciudad
     * de PostgreSQL.
     *
     * Permite modificar un atributo del tipo compuesto
     * direccion sin sustituir el resto de sus atributos.
     *
     * @param id Identificador del cliente.
     * @param ciudad Nueva ciudad del cliente.
     * @throws SQLException Si se produce un error SQL.
     */
    @Override
    public void cambiarCiudad(
            long id,
            String ciudad
    ) throws SQLException {

        /*
         * Utilizamos la sintaxis de escape de JDBC
         * para invocar una rutina almacenada.
         *
         * call indica que queremos realizar una llamada.
         *
         * Los dos interrogantes representan los
         * parámetros de entrada del procedimiento.
         *
         * Su equivalente en pgAdmin sería:
         *
         * CALL public.cambiar_ciudad(1, 'Vigo');
         */
        String sql = "{call public.cambiar_ciudad(?, ?)}";

        /*
         * Abrimos la conexión y utilizamos prepareCall().
         *
         * A diferencia de prepareStatement(), este método
         * devuelve un objeto CallableStatement.
         *
         * CallableStatement permite trabajar con rutinas
         * almacenadas y parámetros de entrada y salida.
         */
        try (Connection conexion = Conexion.abrir();
             CallableStatement cs = conexion.prepareCall(sql)) {

            /*
             * Primer parámetro de entrada.
             *
             * Identificador del cliente cuya ciudad
             * queremos modificar.
             */
            cs.setLong(1, id);

            /*
             * Segundo parámetro de entrada.
             *
             * Nueva ciudad que recibirá el procedimiento.
             */
            cs.setString(2, ciudad);

            /*
             * Ejecutamos el procedimiento almacenado.
             *
             * PostgreSQL ejecutará las instrucciones SQL
             * que contiene cambiar_ciudad().
             *
             * La lógica de actualización se encuentra
             * almacenada en la propia base de datos.
             */
            cs.execute();

            /*
             * No necesitamos recuperar ningún resultado.
             *
             * Por eso este método devuelve void.
             *
             * Si el procedimiento genera una excepción,
             * JDBC la propagará mediante SQLException.
             */
        }
    }


    // =====================================================
    // 6. CAMBIAR PREFERENCIAS JSONB
    // =====================================================

    /**
     * Sustituye el documento JSONB de preferencias
     * de un cliente existente.
     *
     * @param id Identificador del cliente.
     * @param json Nuevo documento JSON.
     * @return true si se ha actualizado una fila.
     * @throws SQLException Si se produce un error SQL.
     */
    @Override
    public boolean cambiarPreferencias(
            long id,
            String json
    ) throws SQLException {

        /*
         * Construimos una sentencia UPDATE que modifica
         * únicamente la columna preferencias.
         *
         * ?::jsonb indica que PostgreSQL debe convertir
         * el parámetro recibido al tipo JSONB.
         *
         * Si el texto no contiene un JSON válido,
         * PostgreSQL generará una excepción.
         *
         * Esta operación sustituye el documento completo.
         * No modifica únicamente una propiedad concreta.
         */
        String sql = """
                UPDATE public.cliente
                SET preferencias = ?::jsonb
                WHERE id = ?
                """;

        // Abrimos la conexión y preparamos la sentencia.
        try (Connection conexion = Conexion.abrir();
             PreparedStatement ps = conexion.prepareStatement(sql)) {

            /*
             * Primer parámetro: documento JSON.
             *
             * Desde Java lo enviamos como String.
             * PostgreSQL lo convierte a JSONB.
             */
            ps.setString(1, json);

            // Segundo parámetro: identificador del cliente.
            ps.setLong(2, id);

            /*
             * Ejecutamos la actualización y recuperamos
             * el número de filas afectadas.
             */
            int filas = ps.executeUpdate();

            /*
             * Devolvemos true si se ha actualizado
             * exactamente un cliente.
             */
            return filas == 1;
        }
    }


    // =====================================================
    // 7. CONSULTAR EL TOTAL MEDIANTE UNA FUNCIÓN
    // =====================================================

    /**
     * Ejecuta la función almacenada total_clientes()
     * de PostgreSQL.
     *
     * La función devuelve el número total de clientes
     * almacenados en la tabla.
     *
     * @return Número total de clientes.
     * @throws SQLException Si se produce un error SQL.
     */
    @Override
    public long total() throws SQLException {

        /*
         * Sintaxis JDBC para invocar una función almacenada
         * que devuelve un resultado.
         *
         * El primer interrogante representa el valor
         * de retorno de la función.
         *
         * A diferencia del procedimiento cambiar_ciudad(),
         * esta función no recibe parámetros de entrada.
         *
         * Su equivalente en pgAdmin sería:
         *
         * SELECT public.total_clientes();
         */
        String sql = "{? = call public.total_clientes()}";

        /*
         * Abrimos la conexión y preparamos la llamada
         * mediante un CallableStatement.
         */
        try (Connection conexion = Conexion.abrir();
             CallableStatement cs = conexion.prepareCall(sql)) {

            /*
             * Registramos el parámetro de salida.
             *
             * 1 indica la posición del parámetro.
             *
             * Types.BIGINT indica el tipo SQL del resultado
             * que esperamos recibir desde PostgreSQL.
             *
             * La clase Types pertenece al paquete java.sql.
             *
             * BIGINT se corresponde con long en Java.
             */
            cs.registerOutParameter(1, Types.BIGINT);

            /*
             * Ejecutamos la función almacenada.
             *
             * PostgreSQL calcula el número de clientes
             * y devuelve el resultado a JDBC.
             */
            cs.execute();

            /*
             * Recuperamos el valor del parámetro de salida.
             *
             * getLong(1) obtiene el resultado de la función
             * y lo almacena en una variable de tipo long.
             *
             * En este caso no utilizamos un ResultSet,
             * sino el parámetro de salida del CallableStatement.
             */
            long totalClientes = cs.getLong(1);

            /*
             * Devolvemos el resultado al código que
             * ha invocado el método.
             *
             * PrincipalController utilizará este valor
             * para mostrar el total en la interfaz gráfica.
             */
            return totalClientes;
        }
    }
}