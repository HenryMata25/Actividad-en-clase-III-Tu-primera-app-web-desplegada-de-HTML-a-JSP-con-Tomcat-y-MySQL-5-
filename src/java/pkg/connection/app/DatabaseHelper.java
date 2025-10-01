package pkg.connection.app;
import java.sql.*;
public class DatabaseHelper {
    Connection conn;
    public DatabaseHelper() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost/tienda", "root", "Admin$1234");
        } catch (Exception ex) {
            throw new RuntimeException("Error en conexión", ex);
        }
    }
    public void insertProducto(int id, String nombre, double precio, int stock) {
        try {
            PreparedStatement ps = conn.prepareStatement(
                "INSERT INTO productos (id, nombre, precio, stock) VALUES (?, ?, ?, ?)");
            ps.setInt(1, id);
            ps.setString(2, nombre);
            ps.setDouble(3, precio);
            ps.setInt(4, stock);
            ps.executeUpdate();
        } catch (SQLException ex) {
            throw new RuntimeException("Error al insertar", ex);
        }
    }
    public ResultSet getProductos() {
        try {
            Statement st = conn.createStatement();
            return st.executeQuery("SELECT * FROM productos");
        } catch (SQLException ex) {
            throw new RuntimeException("Error al consultar", ex);
        }
    }
}