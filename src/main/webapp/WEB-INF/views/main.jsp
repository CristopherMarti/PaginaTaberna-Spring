<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Taberna del Monkey</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/main.css">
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

    <!-- Main Content -->
    <main class="container">
        <section class="inicio" id="inicio">
            <div class="info-section">
                <p class="greeting">Hola, Bienvenido a la Taberna del Monkey <span class="highlight">✌️</span></p>
                <h1 class="title">Tradición</h1>
                <p class="tagline">Memorias</p>
                <p class="description">
                    Somos una empresa "Taberna del Monkey", un lugar donde la tradición y la modernidad se encuentran para ofrecerte una experiencia única. Ubicado en el corazón de la hermosa "Ciudad Incontrastable", nuestro bar es un homenaje a la rica herencia cultural de los Andes, presentando una selección exclusiva de bebidas tradicionales y contemporáneas elaboradas con ingredientes autóctonos.
                </p>
            </div>
            <div class="image-section">
                <img src="${pageContext.request.contextPath}/img/Taberna.jpg" alt="Interior de la Taberna del Monkey" class="perfil-imagen" loading="lazy">
            </div>
        </section>
    </main>

    <!-- Services Section -->
    <section class="servicio">
        <div class="container">
            <div class="collage-div">
                <h2 class="text_01">Cómo puedo ayudarte</h2>
            </div>
            <p class="description_01">
                Servicios especializados en la creación de cócteles.
            </p>
        </div>
    </section>

    <!-- History Section -->
    <section class="vision">
        <div class="container">
            <h2 class="text_02">Historia</h2>
            <div class="divider"></div>
            <div class="mi-grid">
                <div class="image-section">
                    <img src="${pageContext.request.contextPath}/LogosTabernas/Logo-negro.png" alt="Logo histórico de la Taberna del Monkey" class="mi-imagen" loading="lazy">
                </div>
                <div class="vision-content">
                    <p>Nuestra empresa se fundó hace 25 años, comienza con el amor y la pasión compartida por las tradiciones andinas de Martin y Yesenia...</p>
                    <p>El éxito de la taberna no tardó en llegar. Sus cócteles de chicha morada y bebidas a base de frutas exóticas se convirtieron en los favoritos...</p>
                    <p>Martin y Yesenia continuaron innovando, siempre fieles a su misión de preservar y compartir la cultura andina...</p>
                </div>
            </div>
        </div>
    </section>
</body>
</html>