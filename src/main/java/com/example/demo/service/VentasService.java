package com.example.demo.service;

import com.example.demo.entity.Ventas;
import java.util.List;

public interface VentasService {

    List<Ventas> listarTodas();

    Ventas buscarPorId(Long id);

    void guardar(Ventas venta);

    void actualizar(Ventas venta);

    void eliminar(Long id);

    List<Ventas> buscarPorAdministrador(String admDni);
}