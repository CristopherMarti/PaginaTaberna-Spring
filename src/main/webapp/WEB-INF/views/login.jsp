<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login - Taberna del monkey</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
  <div class="contenedor-principal">
    <img src="${pageContext.request.contextPath}/LogosTabernas/Logo-negro.png" alt="Logo taberna" class="logo-empresa">

    <!-- Formulario LOGIN -->
    <div class="formulario">
      <h2>Login</h2>

      <!-- ✅ CAMBIO AQUÍ: action apunta a /login en lugar de /LoginServlet -->
      <form id="login-form" action="${pageContext.request.contextPath}/login" method="post">
        <div class="input-contenedor">
          <i class="fas fa-envelope"></i>
          <input type="email" id="email" name="email" placeholder="Correo Electrónico" required>
        </div>

        <div class="input-contenedor">
          <i class="fas fa-lock"></i>
          <input type="password" id="password" name="password" placeholder="Contraseña" required>
        </div>

        <button type="submit" class="boton">Ingresar</button>

        <p class="texto-legal">Al ingresar, aceptas nuestras Condiciones de uso y Política de privacidad.</p>

        <%-- Mostrar mensaje de error si existe --%>
        <% if (request.getAttribute("error") != null) { %>
          <p class="mensaje-error" style="color: red; text-align: center; margin-top: 10px;">
            <%= request.getAttribute("error") %>
          </p>
        <% } %>
      </form>
    </div>

    <a href="${pageContext.request.contextPath}/" class="volver-inicio">Volver al inicio</a>
  </div>
</body>
</html>