<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Juego ¿IA o Real?</title>
        <link rel="stylesheet" href="css/estilos.css">
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@500&display=swap" rel="stylesheet">
    </head>

    <body>
        <%@include file="componentes/navbar.jsp"%>
        <main class="contenedor">

            <section class="bienvenida">
                <h2>Detecta si el contenido fue creado por IA</h2>
                <p>
                    Observa la imagen o lee el texto. Después selecciona si crees que fue generado por IA
                    o si corresponde a contenido real.
                </p>
            </section>

            <section class="tarjeta juego">
                <h3 id="numeroPregunta">Pregunta 1 de 6</h3>

                <div class="contenido-juego" id="contenedorContenido">
                    <!-- Aquí se carga texto o imagen -->
                </div>

                <div class="opciones">
                    <button onclick="responder('IA')">IA Generativa</button>
                    <button onclick="responder('REAL')">Real</button>
                </div>

                <p id="resultado"></p>
                <p id="puntaje">Puntaje: 0</p>

                <button class="boton" onclick="siguientePregunta()">Siguiente pregunta</button>
            </section>

        </main>

        <%@include file="componentes/footer.jsp"%>
        <script>
            let preguntaActual = 0;
            let puntaje = 0;
            let respondida = false;

            const preguntas = [
                {tipo: "texto", contenido: "La realidad es aquello que, incluso aunque dejes de creer en ello, sigue existiendo.", respuesta: "REAL", explicacion: "La frase pertenece al escritor de ciencia ficción Philip K. Dick."},
                {
                    tipo: "imagen",
                    contenido: "img/papaBalenciaga.jpg",
                    respuesta: "IA",
                    explicacion: "La imagen del Papa con chamarra Balenciaga fue generada con IA y se volvió viral como fake news."
                },
                {
                    tipo: "texto",
                    contenido: "La humanidad ha llegado a un punto donde las máquinas ya no solo responden preguntas; comienzan a moldear emociones, decisiones y memorias colectivas.",
                    respuesta: "IA",
                    explicacion: "El texto fue generado con IA imitando estilo reflexivo y fue diseñado para parecer una cita real."
                },
                {
                    tipo: "imagen",
                    contenido: "img/flamingoReal.jpg",
                    respuesta: "REAL",
                    explicacion: "Esta fotografía es completamente real, aunque muchas personas pensaron que había sido generada por IA."
                },
                {
                    tipo: "texto",
                    contenido: "La parte más triste de la vida actualmente es que la ciencia acumula conocimiento más rápido de lo que la sociedad acumula sabiduría.",
                    respuesta: "REAL",
                    explicacion: "La frase pertenece al escritor y científico Isaac Asimov."
                },
                {
                    tipo: "imagen",
                    contenido: "img/pentagonoIA.jpg",
                    respuesta: "IA",
                    explicacion: "La falsa explosión del Pentágono fue una imagen generada con IA que causó desinformación en redes."
                }
            ];

            function cargarPregunta() {
                let contenedor = document.getElementById("contenedorContenido");

                document.getElementById("numeroPregunta").innerHTML =
                        "Pregunta " + (preguntaActual + 1) + " de " + preguntas.length;

                contenedor.innerHTML = "";

                if (preguntas[preguntaActual].tipo === "texto") {
                    contenedor.innerHTML = "<p>" + preguntas[preguntaActual].contenido + "</p>";
                } else {
                    contenedor.innerHTML = "<img class='imagen-juego' src='" + preguntas[preguntaActual].contenido + "' alt='Imagen del juego'>";
                }

                document.getElementById("resultado").innerHTML = "";
                document.getElementById("resultado").className = "";
                respondida = false;
            }

            function responder(respuestaUsuario) {
                if (respondida) {
                    return;
                }

                let pregunta = preguntas[preguntaActual];
                let resultado = document.getElementById("resultado");

                if (respuestaUsuario === pregunta.respuesta) {
                    puntaje += 20;
                    resultado.innerHTML = "Correcto. " + pregunta.explicacion;
                    resultado.className = "correcto";
                } else {
                    resultado.innerHTML = "Incorrecto. " + pregunta.explicacion;
                    resultado.className = "incorrecto";
                }

                document.getElementById("puntaje").innerHTML = "Puntaje: " + puntaje;
                respondida = true;
            }

            function siguientePregunta() {
                if (preguntaActual < preguntas.length - 1) {
                    preguntaActual++;
                    cargarPregunta();
                } else {

                    document.getElementById("numeroPregunta").innerHTML =
                            "Juego terminado";

                    document.getElementById("contenedorContenido").innerHTML =
                            "<p>Tu puntaje final fue: " + puntaje + " puntos.</p>";

                    document.getElementById("resultado").innerHTML =
                            "<br><a class='boton' href='guardarPuntaje.jsp?puntaje=" + puntaje + "'>Guardar puntaje</a>";

                }
            }

            cargarPregunta();
        </script>

    </body>
</html>