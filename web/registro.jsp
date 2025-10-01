<%@page import="pkg.connection.app.DatabaseHelper"%>
<%@page import="java.sql.*"%>
<%
    int id = Integer.parseInt(request.getParameter("txtId"));
    String nombre = request.getParameter("txtNombre");
    double precio = Double.parseDouble(request.getParameter("txtPrecio"));
    int stock = Integer.parseInt(request.getParameter("txtStock"));

    DatabaseHelper db = new DatabaseHelper();
    db.insertProducto(id, nombre, precio, stock);
    response.sendRedirect("lista.jsp");
%>