package conexion;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    private static final String URL = "jdbc:mysql://127.0.0.1:3306/plataforma_ia_generativa?useSSL=false&serverTimezone=UTC";
    private static final String USUARIO = "root";
    private static final String CONTRASENA = "";

    public static Connection conectar() {

        Connection conexion = null;

        try {

            Class.forName("com.mysql.jdbc.Driver");

            conexion = DriverManager.getConnection(URL, USUARIO, CONTRASENA);

            System.out.println("Conexión exitosa");

        } catch (ClassNotFoundException e) {

            System.out.println("No se encontró el driver MySQL");
            e.printStackTrace();

        } catch (SQLException e) {

            System.out.println("Error de conexión MySQL");
            e.printStackTrace();
        }

        return conexion;
    }
}