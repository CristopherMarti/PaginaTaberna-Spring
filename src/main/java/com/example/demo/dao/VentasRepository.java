package com.example.demo.dao;

import com.example.demo.entity.Ventas;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class VentasRepository implements VentasDAO {

    private final JdbcTemplate jdbcTemplate;

    public VentasRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<Ventas> ventasRowMapper = new RowMapper<Ventas>() {
        @Override
        public Ventas mapRow(ResultSet rs, int rowNum) throws SQLException {
            return new Ventas(
                    rs.getLong("ven_id"),
                    rs.getTimestamp("ven_fecha") != null ?
                            rs.getTimestamp("ven_fecha").toLocalDateTime() : null,
                    rs.getString("ven_metodo"),
                    rs.getBigDecimal("ven_total"),
                    rs.getString("ven_estado"),
                    rs.getString("adm_dni")
            );
        }
    };

    @Override
    public List<Ventas> listarTodas() {
        String query = "SELECT * FROM ventas ORDER BY ven_fecha DESC";
        return jdbcTemplate.query(query, ventasRowMapper);
    }

    @Override
    public Ventas buscarPorId(Long id) {
        String query = "SELECT * FROM ventas WHERE ven_id = ?";
        List<Ventas> ventas = jdbcTemplate.query(query, ventasRowMapper, id);
        return ventas.isEmpty() ? null : ventas.get(0);
    }

    @Override
    public int insertar(Ventas venta) {
        String query = "INSERT INTO ventas (ven_metodo, ven_total, ven_estado, adm_dni) VALUES (?, ?, ?, ?)";
        return jdbcTemplate.update(query,
                venta.getMetodo(),
                venta.getTotal(),
                venta.getEstado(),
                venta.getAdmDni()
        );
    }

    @Override
    public int actualizar(Ventas venta) {
        String query = "UPDATE ventas SET ven_metodo = ?, ven_total = ?, ven_estado = ? WHERE ven_id = ?";
        return jdbcTemplate.update(query,
                venta.getMetodo(),
                venta.getTotal(),
                venta.getEstado(),
                venta.getId()
        );
    }

    @Override
    public int eliminar(Long id) {
        String query = "DELETE FROM ventas WHERE ven_id = ?";
        return jdbcTemplate.update(query, id);
    }

    @Override
    public List<Ventas> buscarPorAdministrador(String admDni) {
        String query = "SELECT * FROM ventas WHERE adm_dni = ? ORDER BY ven_fecha DESC";
        return jdbcTemplate.query(query, ventasRowMapper, admDni);
    }
}