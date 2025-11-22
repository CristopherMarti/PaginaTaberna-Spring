package com.example.demo.dao;

import com.example.demo.entity.Producto;
import java.util.List;

public interface ProductoDAO {

    List<Producto> listarTodos();

    Producto buscarPorId(Long id);

    int insertar(Producto producto);

    int actualizar(Producto producto);

    int eliminar(Long id);

    Long contarProductos();

    List<Producto> buscarPorTipoProducto(Long idTipoProducto);
}