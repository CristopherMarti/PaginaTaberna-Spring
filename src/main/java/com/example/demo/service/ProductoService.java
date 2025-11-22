package com.example.demo.service;

import com.example.demo.entity.Producto;
import java.util.List;

public interface ProductoService {

    List<Producto> listarTodos();

    Producto buscarPorId(Long id);

    void guardar(Producto producto);

    void actualizar(Producto producto);

    void eliminar(Long id);

    Long contarProductos();

    List<Producto> buscarPorTipoProducto(Long idTipoProducto);
}