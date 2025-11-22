package com.example.demo.service;

import com.example.demo.entity.Administrador;
import java.util.List;

public interface AdministradorService {

    List<Administrador> listarTodos();

    Administrador buscarPorDni(String dni);

    Administrador validarLogin(String correo, String contrasena);

    void guardar(Administrador administrador);

    void actualizar(Administrador administrador);

    void eliminar(String dni);

    Administrador saveAdministrador(Administrador admin);
}