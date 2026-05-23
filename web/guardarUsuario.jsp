<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>

<%
    String nombre = request.getParameter("nombre");
    String correo = request.getParameter("correo");
    String contrasena = request.getParameter("contrasena");

    Connection conexion = Conexion.conectar();

    String sql = "INSERT INTO usuarios(nombre, correo, contrasena, fecha_registro) VALUES (?, ?, ?, NOW())";

    PreparedStatement ps = conexion.prepareStatement(sql);

    ps.setString(1, nombre);
    ps.setString(2, correo);
    ps.setString(3, contrasena);

    ps.executeUpdate();

    response.sendRedirect("login.jsp");
%>