package com.example.demo.dao;

import com.example.demo.entity.Administrador;
import java.util.List;

public interface AdministradorDAO {

    List<Administrador> listarTodos();

    Administrador buscarPorDni(String dni);

    Administrador buscarPorCorreo(String correo);

    int insertar(Administrador administrador);

    int actualizar(Administrador administrador);

    int eliminar(String dni);

    void guardar(Administrador admin);
}