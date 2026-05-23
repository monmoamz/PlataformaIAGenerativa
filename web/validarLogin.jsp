<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>

<%
    String correo = request.getParameter("correo");
    String contrasena = request.getParameter("contrasena");

    Connection conexion = Conexion.conectar();

    String sql = "SELECT * FROM usuarios WHERE correo=? AND contrasena=?";

    PreparedStatement ps = conexion.prepareStatement(sql);

    ps.setString(1, correo);
    ps.setString(2, contrasena);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){

        session.setAttribute("usuario", rs.getString("nombre"));
        session.setAttribute("id_usuario", rs.getInt("id_usuario"));

        response.sendRedirect("index.jsp");

    }else{
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error login</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

<div class="contenedor">
    <div class="tarjeta">
        <h2 class="incorrecto">Usuario o contraseña incorrectos</h2>
        <br>
        <a class="boton" href="login.jsp">Volver al login</a>
    </div>
</div>

</body>
</html>

<%
    }
%>