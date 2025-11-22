package com.example.demo.dao;

import com.example.demo.entity.TipoProducto;
import java.util.List;

public interface TipoProductoDAO {

    List<TipoProducto> listarTodos();

    TipoProducto buscarPorId(Long id);

    int insertar(TipoProducto tipoProducto);

    int actualizar(TipoProducto tipoProducto);

    int eliminar(Long id);

    Long contarTipos();
}