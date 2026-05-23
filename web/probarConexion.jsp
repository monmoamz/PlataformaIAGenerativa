<%@page import="java.sql.Connection"%>
<%@page import="conexion.Conexion"%>

<%
    Connection conexion = Conexion.conectar();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Prueba de conexión</title>
    <link rel="stylesheet" href="css/estilos.css">
            <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500&display=swap" rel="stylesheet">
</head>
<body>

<div class="contenedor">

    <div class="tarjeta">

        <h2>Prueba de conexión MySQL</h2>

        <br>

        <%
            if(conexion != null){
        %>

            <p class="correcto">
                Conexión exitosa a la base de datos MySQL.
            </p>

        <%
            }else{
        %>

            <p class="incorrecto">
                Error al conectar con la base de datos.
            </p>

        <%
            }
        %>

    </div>

</div>

</body>
</html>