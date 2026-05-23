<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <link rel="stylesheet" href="css/estilos.css">
            <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500&display=swap" rel="stylesheet">
</head>
<body>

<header>
    <h1>Iniciar Sesión</h1>
</header>

<main class="contenedor">

    <section class="tarjeta login-box">

        <h2>Acceso al sistema</h2>

        <form action="validarLogin.jsp" method="POST">

            <input type="email"
                   name="correo"
                   placeholder="Correo electrónico"
                   required>

            <input type="password"
                   name="contrasena"
                   placeholder="Contraseña"
                   required>

            <button type="submit">
                Ingresar
            </button>
            <br>
<br>

<a class="boton" href="registro.jsp">
    Crear cuenta
</a>

        </form>

    </section>

</main>

</body>
</html>