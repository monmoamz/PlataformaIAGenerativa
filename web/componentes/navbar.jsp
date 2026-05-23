<%
    String usuarioNav = (String) session.getAttribute("usuario");
%>

<header>

    <div class="nav-top">

        <h1>Plataforma IA Generativa</h1>

        <%
            if(usuarioNav != null){
        %>

            <div class="usuario-nav">
                Hola, <%= usuarioNav %>
            </div>

        <%
            }
        %>

    </div>

    <nav>
        <a href="index.jsp">Inicio</a>
        <a href="aprendeIA.jsp">Aprende IA</a>
        <a href="juegoIAReal.jsp">¿IA o Real?</a>
        <a href="consejosNormas.jsp">Consejos</a>
        <a href="ranking.jsp">Ranking</a>
        <a href="login.jsp">Login</a>
    </nav>

</header>