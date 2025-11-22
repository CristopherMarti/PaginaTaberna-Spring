package com.example.demo.service;

import com.example.demo.dao.AdministradorDAO;
import com.example.demo.entity.Administrador;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AdministradorServiceImpl implements AdministradorService {

    private final AdministradorDAO administradorDAO;

    public AdministradorServiceImpl(AdministradorDAO administradorDAO) {
        this.administradorDAO = administradorDAO;
    }

    @Override
    public List<Administrador> listarTodos() {
        return administradorDAO.listarTodos();
    }

    @Override
    public Administrador buscarPorDni(String dni) {
        return administradorDAO.buscarPorDni(dni);
    }

    @Override
    public Administrador validarLogin(String correo, String contrasena) {
        Administrador admin = administradorDAO.buscarPorCorreo(correo);
        if (admin != null && admin.getContrasena().equals(contrasena)) {
            return admin;
        }
        return null;
    }

    @Override
    public void guardar(Administrador administrador) {
        administradorDAO.insertar(administrador);
    }

    @Override
    public void actualizar(Administrador administrador) {
        administradorDAO.actualizar(administrador);
    }

    @Override
    public void eliminar(String dni) {
        administradorDAO.eliminar(dni);
    }

    @Override
    public Administrador saveAdministrador(Administrador admin) { // MÉTODO REQUERIDO
        administradorDAO.guardar(admin); // Llama al DAO para persistir
        return admin;
    }
}