package com.example.demo.Controller;

import com.example.demo.entity.Producto;
import com.example.demo.entity.TipoProducto;
import com.example.demo.service.ProductoService;
import com.example.demo.service.TipoProductoService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.math.BigDecimal;

@Controller
@RequestMapping("/producto")
public class ProductoController {

    private final ProductoService productoService;
    private final TipoProductoService tipoProductoService;

    public ProductoController(ProductoService productoService, TipoProductoService tipoProductoService) {
        this.productoService = productoService;
        this.tipoProductoService = tipoProductoService;
    }

    // LISTAR PRODUCTOS
    @GetMapping("/list")
    public String listarProductos(HttpSession session, Model model) {
        if (session.getAttribute("administrador") == null) {
            return "redirect:/login";
        }

        model.addAttribute("productos", productoService.listarTodos());
        model.addAttribute("tipoProductos", tipoProductoService.listarTodos());
        model.addAttribute("totalProductos", productoService.contarProductos());
        model.addAttribute("totalCategorias", tipoProductoService.contarTipos());

        return "producto/producto_list";
    }

    // CREAR PRODUCTO
    @PostMapping("/crear")
    public String crearProducto(
            @RequestParam("nombre") String nombre,
            @RequestParam("precio") BigDecimal precio,
            @RequestParam(value = "descripcion", required = false) String descripcion,
            @RequestParam(value = "imagen", required = false) String imagen,
            @RequestParam("idTipoProducto") Long idTipoProducto,
            RedirectAttributes redirectAttributes) {

        try {
            TipoProducto tipo = tipoProductoService.buscarPorId(idTipoProducto);
            if (tipo == null) {
                throw new RuntimeException("Tipo de producto no encontrado");
            }

            Producto producto = new Producto();
            producto.setNombre(nombre);
            producto.setPrecio(precio);
            producto.setDescripcion(descripcion);
            producto.setImagen(imagen);
            producto.setTipoProducto(tipo);

            productoService.guardar(producto);
            redirectAttributes.addFlashAttribute("mensaje", "✅ Producto creado exitosamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "❌ Error: " + e.getMessage());
        }

        return "redirect:/producto/list";
    }

    // ACTUALIZAR PRODUCTO
    @PostMapping("/actualizar")
    public String actualizarProducto(
            @RequestParam("id") Long id,
            @RequestParam("nombre") String nombre,
            @RequestParam("precio") BigDecimal precio,
            @RequestParam(value = "descripcion", required = false) String descripcion,
            @RequestParam(value = "imagen", required = false) String imagen,
            @RequestParam("idTipoProducto") Long idTipoProducto,
            RedirectAttributes redirectAttributes) {

        try {
            TipoProducto tipo = tipoProductoService.buscarPorId(idTipoProducto);
            if (tipo == null) {
                throw new RuntimeException("Tipo de producto no encontrado");
            }

            Producto producto = new Producto();
            producto.setId(id);
            producto.setNombre(nombre);
            producto.setPrecio(precio);
            producto.setDescripcion(descripcion);
            producto.setImagen(imagen);
            producto.setTipoProducto(tipo);

            productoService.actualizar(producto);
            redirectAttributes.addFlashAttribute("mensaje", "✅ Producto actualizado exitosamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "❌ Error: " + e.getMessage());
        }

        return "redirect:/producto/list";
    }

    // ELIMINAR PRODUCTO
    @GetMapping("/eliminar/{id}")
    public String eliminarProducto(
            @PathVariable Long id,
            RedirectAttributes redirectAttributes) {

        try {
            productoService.eliminar(id);
            redirectAttributes.addFlashAttribute("mensaje", "✅ Producto eliminado exitosamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "❌ Error: " + e.getMessage());
        }

        return "redirect:/producto/list";
    }

    // BUSCAR POR TIPO PRODUCTO
    @PostMapping("/reporte/productoTipoProducto")
    public String reportePorTipo(
            @RequestParam("id") Long id,
            Model model) {

        model.addAttribute("productos", productoService.buscarPorTipoProducto(id));
        return "producto/reporte/producto";
    }
}