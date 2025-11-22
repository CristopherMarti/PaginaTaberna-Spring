package com.example.demo.service;

import com.example.demo.entity.TipoProducto;
import java.util.List;

public interface TipoProductoService {

    List<TipoProducto> listarTodos();

    TipoProducto buscarPorId(Long id);

    void guardar(TipoProducto tipoProducto);

    void actualizar(TipoProducto tipoProducto);

    void eliminar(Long id);

    Long contarTipos();

    void updateTipo(Long tipId, TipoProducto tipo);

    void deleteTipo(Long id);

    void saveTipo(TipoProducto tipo);
}