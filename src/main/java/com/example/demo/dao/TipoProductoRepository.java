package com.example.demo.dao;

import com.example.demo.entity.TipoProducto;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository
public class TipoProductoRepository implements TipoProductoDAO {

    private final JdbcTemplate jdbcTemplate;

    public TipoProductoRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    private final RowMapper<TipoProducto> tipoProductoRowMapper = new RowMapper<TipoProducto>() {
        @Override
        public TipoProducto mapRow(ResultSet rs, int rowNum) throws SQLException {
            return new TipoProducto(
                    rs.getLong("tip_id"),
                    rs.getString("tip_nombre"),
                    rs.getString("tip_descripcion"),
                    rs.getString("tip_imagen"),
                    rs.getDate("tip_fecha_creacion") != null ?
                            rs.getDate("tip_fecha_creacion").toLocalDate() : null
            );
        }
    };

    @Override
    public List<TipoProducto> listarTodos() {
        String query = "SELECT * FROM tipo_producto ORDER BY tip_id";
        return jdbcTemplate.query(query, tipoProductoRowMapper);
    }

    @Override
    public TipoProducto buscarPorId(Long id) {
        String query = "SELECT * FROM tipo_producto WHERE tip_id = ?";
        List<TipoProducto> tipos = jdbcTemplate.query(query, tipoProductoRowMapper, id);
        return tipos.isEmpty() ? null : tipos.get(0);
    }

    @Override
    public int insertar(TipoProducto tipoProducto) {
        String query = "INSERT INTO tipo_producto (tip_nombre, tip_descripcion, tip_imagen) VALUES (?, ?, ?)";
        return jdbcTemplate.update(query,
                tipoProducto.getNombre(),
                tipoProducto.getDescripcion(),
                tipoProducto.getImagen()
        );
    }

    @Override
    public int actualizar(TipoProducto tipoProducto) {
        String query = "UPDATE tipo_producto SET tip_nombre = ?, tip_descripcion = ?, tip_imagen = ? WHERE tip_id = ?";
        return jdbcTemplate.update(query,
                tipoProducto.getNombre(),
                tipoProducto.getDescripcion(),
                tipoProducto.getImagen(),
                tipoProducto.getId()
        );
    }

    @Override
    public int eliminar(Long id) {
        String query = "DELETE FROM tipo_producto WHERE tip_id = ?";
        return jdbcTemplate.update(query, id);
    }

    @Override
    public Long contarTipos() {
        String query = "SELECT COUNT(*) FROM tipo_producto";
        return jdbcTemplate.queryForObject(query, Long.class);
    }
}