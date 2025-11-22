package com.example.demo.Controller;

import com.example.demo.service.TipoProductoService;
import com.example.demo.entity.TipoProducto;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/tipo-producto")
public class TipoProductoController {

    @Autowired
    private TipoProductoService tipoProductoService;

    @PostMapping("/crear")
    public String crear(
            @RequestParam("tipNombre") String tipNombre,
            @RequestParam(value = "tipDescripcion", required = false) String tipDescripcion,
            @RequestParam(value = "tipImagen", required = false) String tipImagen,
            RedirectAttributes redirectAttributes) {
        try {
            TipoProducto tipo = new TipoProducto();
            tipo.setTipNombre(tipNombre);
            tipo.setTipDescripcion(tipDescripcion);
            tipo.setTipImagen(tipImagen);

            tipoProductoService.saveTipo(tipo);
            redirectAttributes.addFlashAttribute("mensaje", "✅ Tipo creado exitosamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "❌ Error: " + e.getMessage());
        }
        return "redirect:/tipo-producto";
    }

    @PostMapping("/actualizar")
    public String actualizar(
            @RequestParam("tipId") Long tipId,
            @RequestParam("tipNombre") String tipNombre,
            @RequestParam(value = "tipDescripcion", required = false) String tipDescripcion,
            @RequestParam(value = "tipImagen", required = false) String tipImagen,
            RedirectAttributes redirectAttributes) {
        try {
            TipoProducto tipo = new TipoProducto();
            tipo.setTipNombre(tipNombre);
            tipo.setTipDescripcion(tipDescripcion);
            tipo.setTipImagen(tipImagen);

            tipoProductoService.updateTipo(tipId, tipo);
            redirectAttributes.addFlashAttribute("mensaje", "✅ Tipo actualizado exitosamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "❌ Error: " + e.getMessage());
        }
        return "redirect:/tipo-producto";
    }

    @GetMapping("/eliminar/{id}")
    public String eliminar(@PathVariable Long id, RedirectAttributes redirectAttributes) {
        try {
            tipoProductoService.deleteTipo(id);
            redirectAttributes.addFlashAttribute("mensaje", "✅ Tipo eliminado exitosamente");
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "❌ Error: " + e.getMessage());
        }
        return "redirect:/tipo-producto";
    }
}