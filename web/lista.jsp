<%@page import="pkg.connection.app.DatabaseHelper"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista de Productos</title>
    <style>
        table { border-collapse: collapse; width: 60%; }
        th, td { border: 1px solid black; padding: 8px; }
    </style>
</head>
<body>
    <h1>Productos Registrados</h1>
    <a href="index.jsp">Registrar Nuevo</a><br><br>
    <%
        DatabaseHelper db = new DatabaseHelper();
        ResultSet rs = db.getProductos();
    %>
    <table>
        <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Precio</th>
            <th>Stock</th>
        </tr>
        <% while(rs.next()) { %>
            <tr>
                <td><%=rs.getInt("id")%></td>
                <td><%=rs.getString("nombre")%></td>
                <td><%=rs.getDouble("precio")%></td>
                <td><%=rs.getInt("stock")%></td>
            </tr>
        <% } %>
    </table>
</body>
</html>