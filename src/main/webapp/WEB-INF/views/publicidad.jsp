<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>La Taberna del Monkey - Tradición desde 1990</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/publicidad.css">
</head>
<body>
  <nav class="navbar">
    <div class="nav-content">
        <a href="${pageContext.request.contextPath}/" class="logo">
            🍺 Taberna del Monkey
        </a>
        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/">Inicio</a></li>
            <li><a href="${pageContext.request.contextPath}/publicidad">Publicidad</a></li>
            <li><a href="${pageContext.request.contextPath}/contacto">Contacto</a></li>
            <li><a href="${pageContext.request.contextPath}/login">Iniciar Sesión</a></li>
        </ul>
        <button class="mobile-menu">☰</button>
    </div>
  </nav>

  <!-- Hero Section -->
  <section id="inicio" class="hero">
    <div class="hero-content fade-in">
      <div class="hero-badge">DESDE 2000</div>
      <h1 class="hero-title">La Taberna del Monkey</h1>
      <p class="hero-subtitle">Tradición, sabor y cultura en cada sorbo</p>
      <div class="hero-cta">
        <button class="btn btn-secondary" onclick="document.getElementById('especialidades').scrollIntoView({ behavior: 'smooth' })">Ver Especialidades</button>
      </div>
    </div>
  </section>

  <!-- About Section -->
  <section id="nosotros" class="about fade-in">
    <div class="container">
      <div class="about-container">
        <div class="about-image">
          <div class="about-img">
            <img src="${pageContext.request.contextPath}/img/nosotros.jpg" alt="Imagen sobre nosotros" loading="lazy">
          </div>
        </div>
        <div class="about-content">
          <h2 class="section-title">¡Hola! Somos La Taberna</h2>
          <p class="about-text highlight">
            Somos un establecimiento tradicional con más de 30 años de experiencia, especializados en crear momentos memorables a través de bebidas excepcionales y un ambiente acogedor.
          </p>
          <p class="about-text">
            Nuestra pasión por la mixología y la tradición peruana nos impulsa a ofrecer las mejores experiencias gastronómicas. Cada cóctel es preparado con ingredientes seleccionados y recetas que han pasado de generación en generación.
          </p>
          <p class="about-text">
            Ubicados en el corazón del centro histórico, hemos sido testigos de miles de celebraciones, encuentros y momentos especiales.
          </p>
          <div class="about-stats">
            <div class="stat-item">
              <div class="stat-number">20+</div>
              <div class="stat-label">Años de Experiencia</div>
            </div>
            <div class="stat-item">
              <div class="stat-number">500+</div>
              <div class="stat-label">Clientes Satisfechos</div>
            </div>
            <div class="stat-item">
              <div class="stat-number">50+</div>
              <div class="stat-label">Especialidades Únicas</div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- Especialidades -->
  <section id="especialidades" class="especialidades fade-in">
    <div class="container">
      <h2 class="section-title">Nuestras Especialidades</h2>
      <div class="especialidades-showcase">
        <div class="especialidad-item">
          <div class="especialidad-imagen">
            <img src="${pageContext.request.contextPath}/img/pisco-sour.jpg" alt="Pisco Sour Artesanal" loading="lazy">
          </div>
          <h3>Pisco Sour Artesanal</h3>
          <p>Preparado con pisco peruano premium, clara de huevo fresca y nuestra receta tradicional familiar</p>
          <div class="especialidad-price">S/. 28</div>
        </div>
        <div class="especialidad-item featured">
          <div class="featured-badge">MÁS POPULAR</div>
          <div class="especialidad-imagen">
            <img src="${pageContext.request.contextPath}/img/monkey-special.jpg" alt="Monkey Special" loading="lazy">
          </div>
          <h3>Monkey Special</h3>
          <p>Nuestra creación exclusiva con ingredientes secretos, desarrollada por nuestro maestro mixólogo desde 1990</p>
          <div class="especialidad-price">S/. 35</div>
        </div>
        <div class="especialidad-item">
          <div class="especialidad-imagen">
            <img src="${pageContext.request.contextPath}/img/chicha-morada.jpg" alt="Chicha Morada Premium" loading="lazy">
          </div>
          <h3>Chicha Morada Premium</h3>
          <p>Versión gourmet de la bebida tradicional peruana, endulzada con miel de abeja natural</p>
          <div class="especialidad-price">S/. 22</div>
        </div>
      </div>
    </div>
  </section>
</body>
</html>