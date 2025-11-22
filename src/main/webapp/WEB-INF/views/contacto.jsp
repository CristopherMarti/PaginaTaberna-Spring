<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contacto - Taberna del Monkey</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/contacto.css">
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-content">
            <a href="${pageContext.request.contextPath}/main.jsp" class="logo">
                <img src="${pageContext.request.contextPath}/LogosTabernas/Logo-color-rojo.png" alt="Logo Taberna del Monkey">
            </a>
            <input type="checkbox" id="menu-toggle">
            <label for="menu-toggle" class="mobile-menu-label">☰</label>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/">Inicio</a></li>
                <li><a href="${pageContext.request.contextPath}/publicidad">Publicidad</a></li>
                <li><a href="${pageContext.request.contextPath}/contacto">Contacto</a></li>
                <li><a href="${pageContext.request.contextPath}/login">Iniciar Sesión</a></li>
            </ul>
        </div>
    </nav>

    <!-- Contact -->
    <section id="contacto" class="contact">
        <div class="contact-content">
            <h2>¡Vive la Experiencia Completa!</h2>
            <p class="contact-subtitle">Te esperamos para compartir los mejores momentos en el corazón de la ciudad</p>

            <div class="contact-info">
                <div class="contact-item">
                    <div class="contact-icon"></div>
                    <h4>Ubicación</h4>
                    <p>Av. Principal 123<br>Centro Histórico, Huancayo</p>
                </div>
                <div class="contact-item">
                    <div class="contact-icon"></div>
                    <h4>Teléfono</h4>
                    <p>+51 987 654 321<br>Reservas y consultas</p>
                </div>
                <div class="contact-item">
                    <div class="contact-icon"></div>
                    <h4>Horarios</h4>
                    <p>Lunes a Domingo<br>6:00 PM - 2:00 AM</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Conoce Nuestra Taberna -->
    <section class="galeria-contacto">
        <div class="container">
            <h2 class="section-title">Conoce Nuestra Taberna</h2>
            <div class="galeria-grid">
                <div class="galeria-item">
                    <img src="${pageContext.request.contextPath}/img/nosotros.jpg" alt="Ambiente principal de la taberna">
                    <div class="galeria-info">
                        <h4>Ambiente Principal</h4>
                        <p>Disfruta de nuestro espacioso y acogedor salón</p>
                    </div>
                </div>
                <div class="galeria-item">
                    <img src="${pageContext.request.contextPath}/img/Taberna.jpg" alt="Barra de la taberna">
                    <div class="galeria-info">
                        <h4>Barra Premium</h4>
                        <p>Prueba nuestras mejores cervezas y bebidas</p>
                    </div>
                </div>
                <div class="galeria-item">
                    <img src="${pageContext.request.contextPath}/img/pisco-sour.jpg" alt="Zona de bebidas">
                    <div class="galeria-info">
                        <h4>bebidas</h4>
                        <p>Deléitate con nuestra ricas bebidas</p>
                    </div>
                </div>
            </div>
        </div>
    </section>
</body>
</html>