package com.example.demo.service;

import com.example.demo.dao.ProductoDAO;
import com.example.demo.entity.Producto;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductoServiceImpl implements ProductoService {

    private final ProductoDAO productoDAO;

    public ProductoServiceImpl(ProductoDAO productoDAO) {
        this.productoDAO = productoDAO;
    }

    @Override
    public List<Producto> listarTodos() {
        return productoDAO.listarTodos();
    }

    @Override
    public Producto buscarPorId(Long id) {
        return productoDAO.buscarPorId(id);
    }

    @Override
    public void guardar(Producto producto) {
        productoDAO.insertar(producto);
    }

    @Override
    public void actualizar(Producto producto) {
        productoDAO.actualizar(producto);
    }

    @Override
    public void eliminar(Long id) {
        productoDAO.eliminar(id);
    }

    @Override
    public Long contarProductos() {
        return productoDAO.contarProductos();
    }

    @Override
    public List<Producto> buscarPorTipoProducto(Long idTipoProducto) {
        return productoDAO.buscarPorTipoProducto(idTipoProducto);
    }
}