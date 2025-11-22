package com.example.demo.Controller;

import com.example.demo.entity.Administrador;
import com.example.demo.service.AdministradorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/administradores")
public class AdministradorController {

    @Autowired
    private AdministradorService administradorService;

    // POST - Registrar administrador
    @PostMapping("/registro")
    public ResponseEntity<?> registrar(@RequestBody Administrador administrador) {
        try {
            Administrador nuevoAdmin = administradorService.saveAdministrador(administrador);
            administradorService.guardar(administrador);
            return ResponseEntity.status(HttpStatus.CREATED).body(nuevoAdmin);
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body(e.getMessage());
        }
    }

    // POST - Validar login
    @PostMapping("/login")
    public ResponseEntity<?> login(@RequestBody Administrador loginRequest) {
        try {
            Administrador admin = administradorService.validarLogin(
                    // CAMBIO AQUÍ: Usamos getCorreo() en lugar de getAdmCorreo()
                    loginRequest.getCorreo(),
                    // CAMBIO AQUÍ: Usamos getContrasena() en lugar de getAdmContrasena()
                    loginRequest.getContrasena()
            );

            if (admin != null) {
                return ResponseEntity.ok(admin);
            } else {
                return ResponseEntity.status(HttpStatus.UNAUTHORIZED)
                        .body("Credenciales incorrectas");
            }
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.UNAUTHORIZED).body(e.getMessage());
        }
    }
}