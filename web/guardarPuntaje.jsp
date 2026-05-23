<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>

<%
    Integer idUsuario = (Integer) session.getAttribute("id_usuario");

    String puntajeTexto = request.getParameter("puntaje");

    if(idUsuario == null || puntajeTexto == null){
        response.sendRedirect("login.jsp");
        return;
    }

    int puntaje = Integer.parseInt(puntajeTexto);

    Connection conexion = Conexion.conectar();

    String sql = "INSERT INTO puntajes(id_usuario, puntaje, fecha) VALUES (?, ?, NOW())";

    PreparedStatement ps = conexion.prepareStatement(sql);

    ps.setInt(1, idUsuario);
    ps.setInt(2, puntaje);

    ps.executeUpdate();

    response.sendRedirect("ranking.jsp");
%>