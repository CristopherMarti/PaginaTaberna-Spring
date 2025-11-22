package com.example.demo.dao;

import com.example.demo.entity.Administrador;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class AdministradorRepository implements AdministradorDAO {

    private final JdbcTemplate jdbcTemplate;

    public AdministradorRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Administrador> administradorRowMapper = new RowMapper<Administrador>() {
        @Override
        public Administrador mapRow(ResultSet rs, int rowNum) throws SQLException {
            return new Administrador(
                    rs.getString("adm_dni"),
                    rs.getString("adm_nombre"),
                    rs.getString("adm_apellido"),
                    rs.getString("adm_correo"),
                    rs.getString("adm_contrasena")
            );
        }
    };

    @Override
    public List<Administrador> listarTodos() {
        String query = "SELECT * FROM administrador ORDER BY adm_dni";
        return jdbcTemplate.query(query, administradorRowMapper);
    }

    @Override
    public Administrador buscarPorDni(String dni) {
        String query = "SELECT * FROM administrador WHERE adm_dni = ?";
        List<Administrador> admins = jdbcTemplate.query(query, administradorRowMapper, dni);
        return admins.isEmpty() ? null : admins.get(0);
    }

    @Override
    public Administrador buscarPorCorreo(String correo) {
        String query = "SELECT * FROM administrador WHERE adm_correo = ?";
        List<Administrador> admins = jdbcTemplate.query(query, administradorRowMapper, correo);
        return admins.isEmpty() ? null : admins.get(0);
    }

    @Override
    public int insertar(Administrador administrador) {
        String query = "INSERT INTO administrador (adm_dni, adm_nombre, adm_apellido, adm_correo, adm_contrasena) " +
                "VALUES (?, ?, ?, ?, ?)";
        return jdbcTemplate.update(query,
                administrador.getDni(),
                administrador.getNombre(),
                administrador.getApellido(),
                administrador.getCorreo(),
                administrador.getContrasena()
        );
    }

    @Override
    public int actualizar(Administrador administrador) {
        String query = "UPDATE administrador SET adm_nombre = ?, adm_apellido = ?, " +
                "adm_correo = ?, adm_contrasena = ? WHERE adm_dni = ?";
        return jdbcTemplate.update(query,
                administrador.getNombre(),
                administrador.getApellido(),
                administrador.getCorreo(),
                administrador.getContrasena(),
                administrador.getDni()
        );
    }

    @Override
    public int eliminar(String dni) {
        String query = "DELETE FROM administrador WHERE adm_dni = ?";
        return jdbcTemplate.update(query, dni);
    }

    @Override
    public void guardar(Administrador admin) {

    }
}