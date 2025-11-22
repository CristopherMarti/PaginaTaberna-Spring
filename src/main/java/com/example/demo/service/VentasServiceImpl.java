package com.example.demo.service;

import com.example.demo.dao.VentasDAO;
import com.example.demo.entity.Ventas;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class VentasServiceImpl implements VentasService {

    private final VentasDAO ventasDAO;

    public VentasServiceImpl(VentasDAO ventasDAO) {
        this.ventasDAO = ventasDAO;
    }

    @Override
    public List<Ventas> listarTodas() {
        return ventasDAO.listarTodas();
    }

    @Override
    public Ventas buscarPorId(Long id) {
        return ventasDAO.buscarPorId(id);
    }

    @Override
    public void guardar(Ventas venta) {
        ventasDAO.insertar(venta);
    }

    @Override
    public void actualizar(Ventas venta) {
        ventasDAO.actualizar(venta);
    }

    @Override
    public void eliminar(Long id) {
        ventasDAO.eliminar(id);
    }

    @Override
    public List<Ventas> buscarPorAdministrador(String admDni) {
        return ventasDAO.buscarPorAdministrador(admDni);
    }
}