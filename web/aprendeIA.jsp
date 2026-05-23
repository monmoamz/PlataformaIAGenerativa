<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Aprende IA Generativa</title>
    <link rel="stylesheet" href="css/estilos.css">
            <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500&display=swap" rel="stylesheet">
</head>


<body>
<%@include file="componentes/navbar.jsp"%>
<main class="contenedor">

    <section class="bienvenida">
        <h2>¿Qué es la Inteligencia Artificial Generativa?</h2>

        <p>
            La Inteligencia Artificial Generativa es una tecnología capaz de crear
            contenido nuevo como textos, imágenes, código, música y videos mediante
            algoritmos entrenados con grandes cantidades de información.
        </p>
    </section>

    <section class="modulos">

        <div class="tarjeta">
            <h3>Herramientas populares</h3>

            <p>
                Algunas herramientas conocidas son ChatGPT, Gemini, Copilot,
                MidJourney y DALL·E.
            </p>
        </div>

        <div class="tarjeta">
            <h3>Ventajas</h3>

            <p>
                Ayuda a automatizar tareas, generar ideas, acelerar procesos
                creativos y apoyar el aprendizaje.
            </p>
        </div>

        <div class="tarjeta">
            <h3>Desventajas</h3>

            <p>
                Puede generar desinformación, dependencia tecnológica y problemas
                relacionados con privacidad o derechos de autor.
            </p>
        </div>

    </section>

</main>

<%@include file="componentes/footer.jsp"%>
</body>
</html>