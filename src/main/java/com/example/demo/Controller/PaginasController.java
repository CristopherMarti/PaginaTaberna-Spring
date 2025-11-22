package com.example.demo.Controller;

import com.example.demo.entity.Administrador;
import com.example.demo.service.AdministradorService;
import com.example.demo.service.ProductoService;
import com.example.demo.service.TipoProductoService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class PaginasController {

    @Autowired
    private AdministradorService administradorService;

    @Autowired
    private ProductoService productoService;

    @Autowired
    private TipoProductoService tipoProductoService;

    // ==================== PÁGINAS PÚBLICAS ====================

    @GetMapping("/")
    public String main() {
        return "main";
    }

    @GetMapping("/publicidad")
    public String publicidad() {
        return "publicidad";
    }

    @GetMapping("/contacto")
    public String contacto() {
        return "contacto";
    }

    @GetMapping("/login")
    public String login() {
        return "login";
    }

    // ==================== PROCESAR LOGIN ====================

    @PostMapping("/login")
    public String procesarLogin(
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        Administrador admin = administradorService.validarLogin(email, password);

        if (admin != null) {
            session.setAttribute("administrador", admin);
            session.setAttribute("adminNombre", admin.getNombre()); // CAMBIO: Usar getNombre()
            session.setAttribute("adminDni", admin.getDni());       // CAMBIO: Usar getDni()
            return "redirect:/productos";
        } else {
            model.addAttribute("error", "Correo o contraseña incorrectos");
            return "login";
        }
    }

    // ==================== PÁGINAS PROTEGIDAS ====================

    @GetMapping("/productos")
    public String productos(HttpSession session, Model model) {
        if (session.getAttribute("administrador") == null) {
            return "redirect:/login";
        }

        model.addAttribute("adminNombre", session.getAttribute("adminNombre"));
        model.addAttribute("productos", productoService.listarTodos()); // CAMBIO
        model.addAttribute("tipos", tipoProductoService.listarTodos()); // CAMBIO
        model.addAttribute("totalProductos", productoService.contarProductos());
        model.addAttribute("totalCategorias", tipoProductoService.contarTipos());

        return "productos";
    }

    @GetMapping("/tipo-producto")
    public String tipoProducto(HttpSession session, Model model) {
        if (session.getAttribute("administrador") == null) {
            return "redirect:/login";
        }

        model.addAttribute("adminNombre", session.getAttribute("adminNombre"));
        model.addAttribute("tipos", tipoProductoService.listarTodos()); // CAMBIO
        return "tipoProducto";
    }

    @GetMapping("/inventario")
    public String inventario(HttpSession session, Model model) {
        if (session.getAttribute("administrador") == null) {
            return "redirect:/login";
        }

        model.addAttribute("adminNombre", session.getAttribute("adminNombre"));
        return "inventario";
    }

    @GetMapping("/ventas")
    public String ventas(HttpSession session, Model model) {
        if (session.getAttribute("administrador") == null) {
            return "redirect:/login";
        }

        model.addAttribute("adminNombre", session.getAttribute("adminNombre"));
        return "ventas";
    }

    @GetMapping("/metricas")
    public String metricas(HttpSession session, Model model) {
        if (session.getAttribute("administrador") == null) {
            return "redirect:/login";
        }

        model.addAttribute("adminNombre", session.getAttribute("adminNombre"));
        return "metricas";
    }

    // ==================== CERRAR SESIÓN ====================

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}