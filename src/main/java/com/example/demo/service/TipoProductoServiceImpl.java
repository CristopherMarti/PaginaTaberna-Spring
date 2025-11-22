package com.example.demo.service;

import com.example.demo.dao.TipoProductoDAO;
import com.example.demo.entity.TipoProducto;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class TipoProductoServiceImpl implements TipoProductoService {

    private final TipoProductoDAO tipoProductoDAO;

    public TipoProductoServiceImpl(TipoProductoDAO tipoProductoDAO) {
        this.tipoProductoDAO = tipoProductoDAO;
    }

    @Override
    public List<TipoProducto> listarTodos() {
        return tipoProductoDAO.listarTodos();
    }

    @Override
    public TipoProducto buscarPorId(Long id) {
        return tipoProductoDAO.buscarPorId(id);
    }

    @Override
    public void guardar(TipoProducto tipoProducto) {
        tipoProductoDAO.insertar(tipoProducto);
    }

    @Override
    public void actualizar(TipoProducto tipoProducto) {
        tipoProductoDAO.actualizar(tipoProducto);
    }

    @Override
    public void eliminar(Long id) {
        tipoProductoDAO.eliminar(id);
    }

    @Override
    public Long contarTipos() {
        return tipoProductoDAO.contarTipos();
    }

    @Override
    public void updateTipo(Long tipId, TipoProducto tipo) {

    }

    @Override
    public void deleteTipo(Long id) {

    }

    @Override
    public void saveTipo(TipoProducto tipo) {

    }
}