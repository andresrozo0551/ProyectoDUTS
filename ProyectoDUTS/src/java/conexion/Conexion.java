package conexion;
import java.sql.*;

public class Conexion {
    public static Connection conectar() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(
                "jdbc:mysql://127.0.0.1:8080/duts_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                "root", "");
        } catch (Exception e) {
            System.out.println("Error conexion: " + e);
            return null;
        }
    }
}