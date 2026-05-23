<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <title>Plataforma IA Generativa</title>
        <link rel="stylesheet" href="css/estilos.css">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500&display=swap" rel="stylesheet">

    </head>
    <body>

<%@include file="componentes/navbar.jsp"%>

        <main class="contenedor">
            <section class="bienvenida">
                <h2>Bienvenido a la Plataforma IA Generativa</h2>
                <p>
                    Aprende conceptos básicos sobre Inteligencia Artificial Generativa,
                    participa en un juego interactivo y conoce consejos para usar la IA
                    de forma responsable.
                </p>
            </section>

            <section class="modulos">
                <div class="tarjeta">
                    <h3>Aprende IA Generativa</h3>
                    <p>Conoce qué es la IA, sus herramientas, ventajas y desventajas.</p>
                    <a class="boton" href="aprendeIA.jsp">Entrar</a>
                </div>

                <div class="tarjeta">
                    <h3>Juego ¿IA o Real?</h3>
                    <p>Identifica si un contenido fue generado por IA o si es real.</p>
                    <a class="boton" href="juegoIAReal.jsp">Jugar</a>
                </div>

                <div class="tarjeta">
                    <h3>Consejos y Normatividades</h3>
                    <p>Consulta buenas prácticas, privacidad digital y uso responsable.</p>
                    <a class="boton" href="consejosNormas.jsp">Ver más</a>
                </div>
            </section>
        </main>

 <%@include file="componentes/footer.jsp"%>

    </body>
</html>