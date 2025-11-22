package com.example.demo.dao;

import com.example.demo.entity.Ventas;
import java.util.List;

public interface VentasDAO {

    List<Ventas> listarTodas();

    Ventas buscarPorId(Long id);

    int insertar(Ventas venta);

    int actualizar(Ventas venta);

    int eliminar(Long id);

    List<Ventas> buscarPorAdministrador(String admDni);
}