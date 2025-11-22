<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Categorías - Taberna del Monkey</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/tipoProducto.css">
</head>
<body>
    <nav class="navbar">
        <div class="nav-content">
            <a href="${pageContext.request.contextPath}/" class="logo">
                🍺 Taberna del Monkey
            </a>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/productos">Productos</a></li>
                <li><a href="${pageContext.request.contextPath}/inventario">Inventario</a></li>
                <li><a href="${pageContext.request.contextPath}/ventas">Registro de Ventas</a></li>
                <li><a href="${pageContext.request.contextPath}/tipoProducto" class="active" >Tipos de Producto</a></li>
                <li><a href="${pageContext.request.contextPath}/metricas">Métricas</a></li>
                <li><a href="${pageContext.request.contextPath}/" class="logout">Cerrar Sesión</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <header class="header">
            <h1>📋 Gestión de Categorías</h1>
            <p class="subtitle">CRUD Completo - Crear, Leer, Actualizar, Eliminar</p>
        </header>

        <%-- Mostrar mensaje de éxito o error si existe --%>
        <% if (request.getAttribute("mensaje") != null) { %>
            <div class="alerta alerta-success">
                <div class="alerta-icon">✅</div>
                <div class="alerta-content">
                    <p><%= request.getAttribute("mensaje") %></p>
                </div>
            </div>
        <% } %>
        <% if (request.getAttribute("error") != null) { %>
            <div class="alerta alerta-error">
                <div class="alerta-icon">❌</div>
                <div class="alerta-content">
                    <p><%= request.getAttribute("error") %></p>
                </div>
            </div>
        <% } %>

        <!-- Estadísticas -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">📂</div>
                <div class="stat-info">
                    <h3><%= request.getAttribute("totalCategorias") != null ? request.getAttribute("totalCategorias") : "5" %></h3>
                    <p>Total Categorías</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">📦</div>
                <div class="stat-info">
                    <h3><%= request.getAttribute("productosAsociados") != null ? request.getAttribute("productosAsociados") : "6" %></h3>
                    <p>Productos Asociados</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">✅</div>
                <div class="stat-info">
                    <h3><%= request.getAttribute("categoriasActivas") != null ? request.getAttribute("categoriasActivas") : "5" %></h3>
                    <p>Categorías Activas</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">📊</div>
                <div class="stat-info">
                    <h3><%= request.getAttribute("categoriaPopular") != null ? request.getAttribute("categoriaPopular") : "Cocteles" %></h3>
                    <p>Más Popular</p>
                </div>
            </div>
        </div>

        <!-- Botones de Acción -->
        <div class="action-bar">
            <button class="btn btn-primary" onclick="document.getElementById('formNuevaCategoria').scrollIntoView({ behavior: 'smooth' })">
                <span class="btn-icon">➕</span>
                Nueva Categoría
            </button>
            <a href="${pageContext.request.contextPath}/categorias?mostrarOcultas=true" class="btn btn-secondary">
                <span class="btn-icon">👁️</span>
                Ver Ocultas
            </a>
        </div>

        <!-- Formulario de Nueva Categoría -->
        <section class="section-card" id="formNuevaCategoria">
            <div class="section-header">
                <h2>➕ Nueva Categoría</h2>
            </div>

            <form action="${pageContext.request.contextPath}/GuardarCategoriaServlet" method="post">
                <div class="form-group">
                    <label for="categoriaNombre">Nombre *</label>
                    <input type="text" id="categoriaNombre" name="nombre" placeholder="Ej: Licores, Cocteles..." required>
                </div>

                <div class="form-group">
                    <label for="categoriaDescripcion">Descripción</label>
                    <textarea id="categoriaDescripcion" name="descripcion" rows="3" placeholder="Descripción de la categoría..."></textarea>
                </div>

                <div class="form-group">
                    <label for="categoriaImagen">URL Imagen</label>
                    <input type="text" id="categoriaImagen" name="urlImagen" placeholder="https://ejemplo.com/imagen.jpg">
                    <small>Vacío para imagen por defecto</small>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-success">
                        <span class="btn-icon">💾</span>
                        Guardar
                    </button>
                    <button type="reset" class="btn btn-secondary">
                        Cancelar
                    </button>
                </div>
            </form>
        </section>

        <!-- Lista de Categorías -->
        <section class="section-card">
            <div class="section-header">
                <h2 class="section-title">📋 Lista de Categorías</h2>
                <div class="search-box">
                    <form action="${pageContext.request.contextPath}/categorias" method="get">
                        <input type="text" name="busqueda" placeholder="🔍 Buscar categoría..."
                               value="<%= request.getParameter("busqueda") != null ? request.getParameter("busqueda") : "" %>">
                    </form>
                </div>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Imagen</th>
                            <th>Nombre</th>
                            <th>Descripción</th>
                            <th>Productos</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%-- Aquí irían las categorías dinámicas desde la base de datos --%>
                        <%-- Por ahora, muestro datos estáticos de ejemplo --%>
                        <tr>
                            <td><strong>#001</strong></td>
                            <td>
                                <img src="https://via.placeholder.com/80x80?text=Licores" alt="Licores" class="categoria-imagen">
                            </td>
                            <td class="categoria-nombre">Licores</td>
                            <td class="categoria-descripcion-cell">Bebidas alcohólicas destiladas de alta graduación</td>
                            <td class="productos-count">2</td>
                            <td>
                                <div class="actions-cell">
                                    <a href="${pageContext.request.contextPath}/categoria?id=1&action=editar" class="btn-edit">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/OcultarCategoriaServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="1">
                                        <button type="submit" class="btn-hide">👁️ Ocultar</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>#002</strong></td>
                            <td>
                                <img src="https://via.placeholder.com/80x80?text=Cocteles" alt="Cocteles" class="categoria-imagen">
                            </td>
                            <td class="categoria-nombre">Cocteles</td>
                            <td class="categoria-descripcion-cell">Mezclas preparadas de bebidas alcohólicas y no alcohólicas</td>
                            <td class="productos-count">2</td>
                            <td>
                                <div class="actions-cell">
                                    <a href="${pageContext.request.contextPath}/categoria?id=2&action=editar" class="btn-edit">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/OcultarCategoriaServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="2">
                                        <button type="submit" class="btn-hide">👁️ Ocultar</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>#003</strong></td>
                            <td>
                                <img src="https://via.placeholder.com/80x80?text=Cervezas" alt="Cervezas" class="categoria-imagen">
                            </td>
                            <td class="categoria-nombre">Cervezas</td>
                            <td class="categoria-descripcion-cell">Bebidas alcohólicas fermentadas a base de cebada</td>
                            <td class="productos-count">1</td>
                            <td>
                                <div class="actions-cell">
                                    <a href="${pageContext.request.contextPath}/categoria?id=3&action=editar" class="btn-edit">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/OcultarCategoriaServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="3">
                                        <button type="submit" class="btn-hide">👁️ Ocultar</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>#004</strong></td>
                            <td>
                                <img src="https://via.placeholder.com/80x80?text=Gaseosas" alt="Gaseosas" class="categoria-imagen">
                            </td>
                            <td class="categoria-nombre">Gaseosas</td>
                            <td class="categoria-descripcion-cell">Bebidas carbonatadas sin alcohol</td>
                            <td class="productos-count">1</td>
                            <td>
                                <div class="actions-cell">
                                    <a href="${pageContext.request.contextPath}/categoria?id=4&action=editar" class="btn-edit">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/OcultarCategoriaServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="4">
                                        <button type="submit" class="btn-hide">👁️ Ocultar</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>#005</strong></td>
                            <td>
                                <img src="https://via.placeholder.com/80x80?text=Bebidas" alt="Bebidas Calientes" class="categoria-imagen">
                            </td>
                            <td class="categoria-nombre">Bebidas Calientes</td>
                            <td class="categoria-descripcion-cell">Infusiones y bebidas preparadas calientes</td>
                            <td class="productos-count">0</td>
                            <td>
                                <div class="actions-cell">
                                    <a href="${pageContext.request.contextPath}/categoria?id=5&action=editar" class="btn-edit">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/OcultarCategoriaServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="5">
                                        <button type="submit" class="btn-hide">👁️ Ocultar</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </section>
    </div>
</body>
</html>