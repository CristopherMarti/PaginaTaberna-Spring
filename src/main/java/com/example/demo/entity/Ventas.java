package com.example.demo.entity;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class Ventas {

    private Long id;
    private LocalDateTime fecha;
    private String metodo;
    private BigDecimal total;
    private String estado;
    private String admDni;

    // Constructor vacío
    public Ventas() {}

    // Constructor completo
    public Ventas(Long id, LocalDateTime fecha, String metodo, BigDecimal total, String estado, String admDni) {
        this.id = id;
        this.fecha = fecha;
        this.metodo = metodo;
        this.total = total;
        this.estado = estado;
        this.admDni = admDni;
    }

    // Getters y Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public LocalDateTime getFecha() { return fecha; }
    public void setFecha(LocalDateTime fecha) { this.fecha = fecha; }

    public String getMetodo() { return metodo; }
    public void setMetodo(String metodo) { this.metodo = metodo; }

    public BigDecimal getTotal() { return total; }
    public void setTotal(BigDecimal total) { this.total = total; }

    public String getEstado() { return estado; }
    public void setEstado(String estado) { this.estado = estado; }

    public String getAdmDni() { return admDni; }
    public void setAdmDni(String admDni) { this.admDni = admDni; }
}