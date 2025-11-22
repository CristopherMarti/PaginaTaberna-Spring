package com.example.demo.entity;

import java.time.LocalDate;

public class TipoProducto {

    private Long id;
    private String nombre;
    private String descripcion;
    private String imagen;
    private LocalDate fechaCreacion;

    // Constructor vacío
    public TipoProducto() {}

    // Constructor completo
    public TipoProducto(Long id, String nombre, String descripcion, String imagen, LocalDate fechaCreacion) {
        this.id = id;
        this.nombre = nombre;
        this.descripcion = descripcion;
        this.imagen = imagen;
        this.fechaCreacion = fechaCreacion;
    }

    // Getters y Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }

    public String getDescripcion() { return descripcion; }
    public void setDescripcion(String descripcion) { this.descripcion = descripcion; }

    public String getImagen() { return imagen; }
    public void setImagen(String imagen) { this.imagen = imagen; }

    public LocalDate getFechaCreacion() { return fechaCreacion; }
    public void setFechaCreacion(LocalDate fechaCreacion) { this.fechaCreacion = fechaCreacion; }

    public void setTipNombre(String tipNombre) {
    }

    public void setTipDescripcion(String tipDescripcion) {
    }

    public void setTipImagen(String tipImagen) {
    }
}