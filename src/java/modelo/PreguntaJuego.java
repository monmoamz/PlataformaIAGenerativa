package modelo;

public class PreguntaJuego {
    
    private int idPregunta;
    private String contenido;
    private String tipoContenido;
    private String respuestaCorrecta;
    private String explicacion;

    public PreguntaJuego() {
    }

    public PreguntaJuego(int idPregunta, String contenido, String tipoContenido, String respuestaCorrecta, String explicacion) {
        this.idPregunta = idPregunta;
        this.contenido = contenido;
        this.tipoContenido = tipoContenido;
        this.respuestaCorrecta = respuestaCorrecta;
        this.explicacion = explicacion;
    }

    public int getIdPregunta() {
        return idPregunta;
    }

    public void setIdPregunta(int idPregunta) {
        this.idPregunta = idPregunta;
    }

    public String getContenido() {
        return contenido;
    }

    public void setContenido(String contenido) {
        this.contenido = contenido;
    }

    public String getTipoContenido() {
        return tipoContenido;
    }

    public void setTipoContenido(String tipoContenido) {
        this.tipoContenido = tipoContenido;
    }

    public String getRespuestaCorrecta() {
        return respuestaCorrecta;
    }

    public void setRespuestaCorrecta(String respuestaCorrecta) {
        this.respuestaCorrecta = respuestaCorrecta;
    }

    public String getExplicacion() {
        return explicacion;
    }

    public void setExplicacion(String explicacion) {
        this.explicacion = explicacion;
    }
}