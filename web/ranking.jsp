<%@page import="java.sql.*"%>
<%@page import="conexion.Conexion"%>

<%
    Connection conexion = Conexion.conectar();

    String sql =
    "SELECT usuarios.nombre, puntajes.puntaje " +
    "FROM puntajes " +
    "INNER JOIN usuarios ON puntajes.id_usuario = usuarios.id_usuario " +
    "ORDER BY puntajes.puntaje DESC";

    PreparedStatement ps = conexion.prepareStatement(sql);

    ResultSet rs = ps.executeQuery();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ranking</title>

    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>

<%@include file="componentes/navbar.jsp"%>

<div class="contenedor">

    <div class="tarjeta">

        <h2>Ranking de jugadores</h2>

        <br>

        <table class="tabla-ranking">

            <tr>
                <th>Jugador</th>
                <th>Puntaje</th>
            </tr>

            <%
                while(rs.next()){
            %>

            <tr>
                <td><%= rs.getString("nombre") %></td>
                <td><%= rs.getInt("puntaje") %></td>
            </tr>

            <%
                }
            %>

        </table>

    </div>

</div>

<%@include file="componentes/footer.jsp"%>

</body>
</html>