package modelo;

public class Consejo {
    
    private int idConsejo;
    private String titulo;
    private String descripcion;
    private String categoria;

    public Consejo() {
    }

    public Consejo(int idConsejo, String titulo, String descripcion, String categoria) {
        this.idConsejo = idConsejo;
        this.titulo = titulo;
        this.descripcion = descripcion;
        this.categoria = categoria;
    }

    public int getIdConsejo() {
        return idConsejo;
    }

    public void setIdConsejo(int idConsejo) {
        this.idConsejo = idConsejo;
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

    public String getCategoria() {
        return categoria;
    }

    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }
}