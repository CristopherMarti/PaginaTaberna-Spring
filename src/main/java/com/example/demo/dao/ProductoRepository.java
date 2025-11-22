package com.example.demo.dao;

import com.example.demo.entity.Producto;
import com.example.demo.entity.TipoProducto;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@Repository

public class ProductoRepository implements ProductoDAO {

    private final JdbcTemplate jdbcTemplate;

    public ProductoRepository(JdbcTemplate jdbcTemplate) {
        this.jdbcTemplate = jdbcTemplate;
    }

    // RowMapper para convertir ResultSet a Producto
    private final RowMapper<Producto> productoRowMapper = new RowMapper<Producto>() {
        @Override
        public Producto mapRow(ResultSet rs, int rowNum) throws SQLException {
            // Crear TipoProducto desde el JOIN
            TipoProducto tipo = new TipoProducto(
                    rs.getLong("tip_id"),
                    rs.getString("tip_nombre"),
                    rs.getString("tip_descripcion"),
                    rs.getString("tip_imagen"),
                    rs.getDate("tip_fecha_creacion") != null ?
                            rs.getDate("tip_fecha_creacion").toLocalDate() : null
            );

            // Crear Producto con TipoProducto incluido
            return new Producto(
                    rs.getLong("pro_id"),
                    rs.getString("pro_nombre"),
                    rs.getBigDecimal("pro_precio"),
                    rs.getString("pro_descripcion"),
                    rs.getString("pro_imagen"),
                    rs.getDate("pro_fecha_creacion") != null ?
                            rs.getDate("pro_fecha_creacion").toLocalDate() : null,
                    tipo
            );
        }
    };

    @Override
    public List<Producto> listarTodos() {
        String query = "SELECT " +
                "p.pro_id, p.pro_nombre, p.pro_precio, p.pro_descripcion, " +
                "p.pro_imagen, p.pro_fecha_creacion, " +
                "t.tip_id, t.tip_nombre, t.tip_descripcion, t.tip_imagen, t.tip_fecha_creacion " +
                "FROM producto p " +
                "JOIN tipo_producto t ON p.tip_id = t.tip_id " +
                "ORDER BY p.pro_id";
        return jdbcTemplate.query(query, productoRowMapper);
    }

    @Override
    public Producto buscarPorId(Long id) {
        String query = "SELECT " +
                "p.pro_id, p.pro_nombre, p.pro_precio, p.pro_descripcion, " +
                "p.pro_imagen, p.pro_fecha_creacion, " +
                "t.tip_id, t.tip_nombre, t.tip_descripcion, t.tip_imagen, t.tip_fecha_creacion " +
                "FROM producto p " +
                "JOIN tipo_producto t ON p.tip_id = t.tip_id " +
                "WHERE p.pro_id = ?";
        List<Producto> productos = jdbcTemplate.query(query, productoRowMapper, id);
        return productos.isEmpty() ? null : productos.get(0);
    }

    @Override
    public int insertar(Producto producto) {
        String query = "INSERT INTO producto (pro_nombre, pro_precio, pro_descripcion, pro_imagen, tip_id) " +
                "VALUES (?, ?, ?, ?, ?)";
        return jdbcTemplate.update(query,
                producto.getNombre(),
                producto.getPrecio(),
                producto.getDescripcion(),
                producto.getImagen(),
                producto.getTipoProducto().getId()
        );
    }

    @Override
    public int actualizar(Producto producto) {
        String query = "UPDATE producto SET " +
                "pro_nombre = ?, pro_precio = ?, pro_descripcion = ?, " +
                "pro_imagen = ?, tip_id = ? " +
                "WHERE pro_id = ?";
        return jdbcTemplate.update(query,
                producto.getNombre(),
                producto.getPrecio(),
                producto.getDescripcion(),
                producto.getImagen(),
                producto.getTipoProducto().getId(),
                producto.getId()
        );
    }

    @Override
    public int eliminar(Long id) {
        String query = "DELETE FROM producto WHERE pro_id = ?";
        return jdbcTemplate.update(query, id);
    }

    @Override
    public Long contarProductos() {
        String query = "SELECT COUNT(*) FROM producto";
        return jdbcTemplate.queryForObject(query, Long.class);
    }

    @Override
    public List<Producto> buscarPorTipoProducto(Long idTipoProducto) {
        String query = "SELECT " +
                "p.pro_id, p.pro_nombre, p.pro_precio, p.pro_descripcion, " +
                "p.pro_imagen, p.pro_fecha_creacion, " +
                "t.tip_id, t.tip_nombre, t.tip_descripcion, t.tip_imagen, t.tip_fecha_creacion " +
                "FROM producto p " +
                "JOIN tipo_producto t ON p.tip_id = t.tip_id " +
                "WHERE p.tip_id = ?";
        return jdbcTemplate.query(query, productoRowMapper, idTipoProducto);
    }
}