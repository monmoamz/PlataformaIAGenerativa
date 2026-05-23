<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Consejos y Normatividades</title>
    <link rel="stylesheet" href="css/estilos.css">
            <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500&display=swap" rel="stylesheet">
</head>
<body>
<%@include file="componentes/navbar.jsp"%>

<main class="contenedor">

    <section class="bienvenida">
        <h2>Uso responsable de la Inteligencia Artificial</h2>
        <p>
            La IA Generativa puede ser una herramienta muy útil, pero debe utilizarse
            con responsabilidad, criterio y cuidado de la información personal.
        </p>
    </section>

    <section class="modulos">

        <div class="tarjeta">
            <h3>Privacidad digital</h3>
            <p>
                No compartas contraseñas, datos personales, direcciones o información
                sensible dentro de herramientas de Inteligencia Artificial.
            </p>
        </div>

        <div class="tarjeta">
            <h3>Derechos de autor</h3>
            <p>
                Antes de publicar contenido generado por IA, revisa su origen,
                uso permitido y posibles conflictos con propiedad intelectual.
            </p>
        </div>

        <div class="tarjeta">
            <h3>Ética tecnológica</h3>
            <p>
                Evita usar la IA para crear noticias falsas, suplantar personas,
                manipular imágenes o difundir información dañina.
            </p>
        </div>

    </section>

</main>

<%@include file="componentes/footer.jsp"%>

</body>
</html>