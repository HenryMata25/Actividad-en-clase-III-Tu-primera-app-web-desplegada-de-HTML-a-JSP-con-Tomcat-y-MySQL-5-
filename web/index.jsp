<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Registrar Producto</title>
    </head>
    <body>
        <h1>Registrar Producto</h1>
        <form action="registro.jsp" method="post">
            Id: <input type="number" name="txtId"><br>
            Nombre: <input type="text" name="txtNombre"><br>
            Precio: <input type="number" step="0.01" name="txtPrecio"><br>
            Stock: <input type="number" name="txtStock"><br>
            <input type="submit" value="Guardar">
        </form>
        <a href="lista.jsp">Ver Productos</a>
    </body>
</html>