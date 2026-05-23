<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro</title>
    <link rel="stylesheet" href="css/estilos.css">
            <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500&display=swap" rel="stylesheet">
</head>
<body>

<header>
    <h1>Registro de usuario</h1>
</header>

<div class="contenedor">

    <div class="tarjeta login-box">

        <form action="guardarUsuario.jsp" method="POST">

            <input type="text"
                   name="nombre"
                   placeholder="Nombre"
                   required>

            <input type="email"
                   name="correo"
                   placeholder="Correo"
                   required>

            <input type="password"
                   name="contrasena"
                   placeholder="Contraseña"
                   required>

            <button type="submit">
                Registrarse
            </button>

        </form>

        <br>

        <a class="boton" href="login.jsp">
            Ir al login
        </a>

    </div>

</div>

</body>
</html>