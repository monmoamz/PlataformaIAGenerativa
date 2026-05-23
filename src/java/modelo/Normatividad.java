package modelo;

public class Normatividad {
    
    private int idNorma;
    private String titulo;
    private String descripcion;
    private String referencia;

    public Normatividad() {
    }

    public Normatividad(int idNorma, String titulo, String descripcion, String referencia) {
        this.idNorma = idNorma;
        this.titulo = titulo;
        this.descripcion = descripcion;
        this.referencia = referencia;
    }

    public int getIdNorma() {
        return idNorma;
    }

    public void setIdNorma(int idNorma) {
        this.idNorma = idNorma;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public String getReferencia() {
        return referencia;
    }

    public void setReferencia(String referencia) {
        this.referencia = referencia;
    }
}