<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestión de Productos - Taberna del Monkey</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/productos.css">
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="nav-content">
            <a href="${pageContext.request.contextPath}/index.jsp" class="logo">
                <img src="${pageContext.request.contextPath}/LogosTabernas/Logo-color-rojo.png" alt="Logo Taberna del Monkey">
            </a>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/productos" class="active">Productos</a></li>
                <li><a href="${pageContext.request.contextPath}/inventario">Inventario</a></li>
                <li><a href="${pageContext.request.contextPath}/ventas">Registro de Ventas</a></li>
                <li><a href="${pageContext.request.contextPath}/tipoProducto">Tipos de Producto</a></li>
                <li><a href="${pageContext.request.contextPath}/metricas">Métricas</a></li>
                <li><a href="${pageContext.request.contextPath}/" class="logout">Cerrar Sesión</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <!-- Header -->
        <div class="page-header">
            <h1>📦 Catálogo de productos</h1>
            <p class="subtitle">Control completo del catálogo de productos</p>
        </div>

        <!-- Estadísticas rápidas -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">📦</div>
                <div class="stat-info">
                    <h3>${totalProductos != null ? totalProductos : 6}</h3>
                    <p>Total Productos</p>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-icon">🏷️</div>
                <div class="stat-info">
                    <h3>${totalCategorias != null ? totalCategorias : 6}</h3>
                    <p>Categorías</p>
                </div>
            </div>
        </div>

        <!-- Mensajes de éxito o error -->
        <c:if test="${not empty mensaje}">
            <div class="alert alert-success">
                ${mensaje}
            </div>
        </c:if>

        <c:if test="${not empty error}">
            <div class="alert alert-error">
                ${error}
            </div>
        </c:if>

        <!-- Formulario Desplegable -->
        <div class="form-section">
            <input type="checkbox" id="toggle-form" class="form-toggle">
            <label for="toggle-form" class="form-header">
                <h2>➕ Agregar Nuevo Producto</h2>
                <span class="toggle-icon">▼</span>
            </label>

            <div class="form-content">
                <form action="${pageContext.request.contextPath}/productos" method="post" class="form-body">
                    <input type="hidden" name="action" value="crear">

                    <div class="form-group">
                        <label for="productoNombre">Nombre del Producto *</label>
                        <input type="text" id="productoNombre" name="nombre" placeholder="Ej: Pisco Quebranta" required>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label for="productoCategoria">Categoría *</label>
                            <select id="productoCategoria" name="categoria" required>
                                <option value="">Seleccionar...</option>
                                <c:forEach var="categoria" items="${categorias}">
                                    <option value="${categoria.id}">${categoria.nombre}</option>
                                </c:forEach>
                                <!-- Opciones por defecto si no hay categorías cargadas -->
                                <c:if test="${empty categorias}">
                                    <option value="Licores">Licores</option>
                                    <option value="Cócteles">Cócteles</option>
                                    <option value="Cervezas">Cervezas</option>
                                    <option value="Gaseosas">Gaseosas</option>
                                    <option value="Bebidas Calientes">Bebidas Calientes</option>
                                    <option value="Botellas">Botellas</option>
                                    <option value="Vasos y Jarras">Vasos y Jarras</option>
                                </c:if>
                            </select>
                        </div>
                        <div class="form-group">
                            <label for="productoMarca">Marca</label>
                            <input type="text" id="productoMarca" name="marca" placeholder="Ej: Tabernero">
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="productoPrecio">Precio (S/.) *</label>
                        <input type="number" id="productoPrecio" name="precio" step="0.01" min="0" placeholder="0.00" required>
                    </div>

                    <div class="form-group">
                        <label for="productoDescripcion">Descripción</label>
                        <textarea id="productoDescripcion" name="descripcion" rows="3" placeholder="Descripción del producto (opcional)"></textarea>
                    </div>

                    <div class="form-group">
                        <label for="productoImagen">URL de Imagen</label>
                        <input type="text" id="productoImagen" name="imagen" placeholder="https://ejemplo.com/imagen.jpg">
                        <small>Opcional: URL de la imagen del producto</small>
                    </div>

                    <div class="form-actions">
                        <label for="toggle-form" class="btn btn-secondary">Cancelar</label>
                        <button type="submit" class="btn btn-primary">💾 Guardar Producto</button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Tabla de productos -->
        <div class="table-section">
            <h2 class="section-title">Catálogo Completo</h2>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Imagen</th>
                            <th>Nombre</th>
                            <th>Categoría</th>
                            <th>Precio</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${not empty productos}">
                                <c:forEach var="producto" items="${productos}" varStatus="status">
                                    <!-- Fila del producto -->
                                    <tr>
                                        <td><strong>#${producto.id}</strong></td>
                                        <td>
                                            <img src="${not empty producto.imagen ? producto.imagen : 'https://via.placeholder.com/50x50?text=Producto'}"
                                                 alt="${producto.nombre}"
                                                 class="product-image">
                                        </td>
                                        <td><strong>${producto.nombre}</strong></td>
                                        <td>${producto.categoria}</td>
                                        <td class="price">
                                            <fmt:formatNumber value="${producto.precio}" type="currency" currencySymbol="S/. " />
                                        </td>
                                        <td>
                                            <div class="actions-cell">
                                                <input type="checkbox" id="detail-${producto.id}" class="detail-toggle">
                                                <label for="detail-${producto.id}" class="btn btn-view btn-small">👁️ Ver</label>
                                                <a href="${pageContext.request.contextPath}/productos?action=editar&id=${producto.id}"
                                                   class="btn btn-edit btn-small">✏️ Editar</a>
                                                <a href="${pageContext.request.contextPath}/productos?action=eliminar&id=${producto.id}"
                                                   class="btn btn-delete btn-small"
                                                   onclick="return confirm('¿Está seguro de eliminar este producto?')">🗑️ Eliminar</a>
                                            </div>
                                        </td>
                                    </tr>
                                    <!-- Fila de detalles desplegable -->
                                    <tr>
                                        <td colspan="6" style="padding: 0;">
                                            <input type="checkbox" id="detail-${producto.id}" class="detail-toggle">
                                            <div class="detail-content">
                                                <div class="detail-box">
                                                    <div class="detail-grid">
                                                        <div class="detail-image-box">
                                                            <img src="${not empty producto.imagen ? producto.imagen : 'https://via.placeholder.com/150x150?text=' += producto.nombre}"
                                                                 alt="${producto.nombre}">
                                                        </div>
                                                        <div class="detail-info">
                                                            <h3>${producto.nombre}</h3>
                                                            <div class="detail-item">
                                                                <strong>ID:</strong>
                                                                <span>#${producto.id}</span>
                                                            </div>
                                                            <div class="detail-item">
                                                                <strong>Categoría:</strong>
                                                                <span>${producto.categoria}</span>
                                                            </div>
                                                            <div class="detail-item">
                                                                <strong>Marca:</strong>
                                                                <span>${not empty producto.marca ? producto.marca : 'N/A'}</span>
                                                            </div>
                                                            <div class="detail-item">
                                                                <strong>Precio:</strong>
                                                                <span class="price">
                                                                    <fmt:formatNumber value="${producto.precio}" type="currency" currencySymbol="S/. " />
                                                                </span>
                                                            </div>
                                                            <div class="detail-item">
                                                                <strong>Descripción:</strong>
                                                                <span>${not empty producto.descripcion ? producto.descripcion : 'Sin descripción'}</span>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:when>
                            <c:otherwise>
                                <!-- Datos de ejemplo si no hay productos -->
                                <!-- Producto 1 -->
                                <tr>
                                    <td><strong>#001</strong></td>
                                    <td>
                                        <img src="https://via.placeholder.com/50x50?text=Pisco" alt="Pisco Quebranta" class="product-image">
                                    </td>
                                    <td><strong>Pisco Quebranta</strong></td>
                                    <td>Licores</td>
                                    <td class="price">S/. 45.00</td>
                                    <td>
                                        <div class="actions-cell">
                                            <input type="checkbox" id="detail-1" class="detail-toggle">
                                            <label for="detail-1" class="btn btn-view btn-small">👁️ Ver</label>
                                            <a href="#editar-1" class="btn btn-edit btn-small">✏️ Editar</a>
                                            <a href="#eliminar-1" class="btn btn-delete btn-small">🗑️ Eliminar</a>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="6" style="padding: 0;">
                                        <input type="checkbox" id="detail-1" class="detail-toggle">
                                        <div class="detail-content">
                                            <div class="detail-box">
                                                <div class="detail-grid">
                                                    <div class="detail-image-box">
                                                        <img src="https://via.placeholder.com/150x150?text=Pisco+Quebranta" alt="Pisco Quebranta">
                                                    </div>
                                                    <div class="detail-info">
                                                        <h3>Pisco Quebranta</h3>
                                                        <div class="detail-item">
                                                            <strong>ID:</strong>
                                                            <span>#001</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Categoría:</strong>
                                                            <span>Licores</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Marca:</strong>
                                                            <span>Tabernero</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Precio:</strong>
                                                            <span class="price">S/. 45.00</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Descripción:</strong>
                                                            <span>Pisco puro de uva Quebranta</span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                </tr>

                                <!-- Producto 2 -->
                                <tr>
                                    <td><strong>#002</strong></td>
                                    <td>
                                        <img src="https://via.placeholder.com/50x50?text=Coca" alt="Coca Cola" class="product-image">
                                    </td>
                                    <td><strong>Coca Cola</strong></td>
                                    <td>Gaseosas</td>
                                    <td class="price">S/. 3.50</td>
                                    <td>
                                        <div class="actions-cell">
                                            <input type="checkbox" id="detail-2" class="detail-toggle">
                                            <label for="detail-2" class="btn btn-view btn-small">👁️ Ver</label>
                                            <a href="#editar-2" class="btn btn-edit btn-small">✏️ Editar</a>
                                            <a href="#eliminar-2" class="btn btn-delete btn-small">🗑️ Eliminar</a>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="6" style="padding: 0;">
                                        <input type="checkbox" id="detail-2" class="detail-toggle">
                                        <div class="detail-content">
                                            <div class="detail-box">
                                                <div class="detail-grid">
                                                    <div class="detail-image-box">
                                                        <img src="https://via.placeholder.com/150x150?text=Coca+Cola" alt="Coca Cola">
                                                    </div>
                                                    <div class="detail-info">
                                                        <h3>Coca Cola</h3>
                                                        <div class="detail-item">
                                                            <strong>ID:</strong>
                                                            <span>#002</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Categoría:</strong>
                                                            <span>Gaseosas</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Marca:</strong>
                                                            <span>Coca Cola</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Precio:</strong>
                                                            <span class="price">S/. 3.50</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Descripción:</strong>
                                                            <span>Gaseosa cola 500ml</span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                </tr>

                                <!-- Producto 3 -->
                                <tr>
                                    <td><strong>#003</strong></td>
                                    <td>
                                        <img src="https://via.placeholder.com/50x50?text=Vaso" alt="Vaso Cervecero" class="product-image">
                                    </td>
                                    <td><strong>Vaso Cervecero</strong></td>
                                    <td>Vasos y Jarras</td>
                                    <td class="price">S/. 8.00</td>
                                    <td>
                                        <div class="actions-cell">
                                            <input type="checkbox" id="detail-3" class="detail-toggle">
                                            <label for="detail-3" class="btn btn-view btn-small">👁️ Ver</label>
                                            <a href="#editar-3" class="btn btn-edit btn-small">✏️ Editar</a>
                                            <a href="#eliminar-3" class="btn btn-delete btn-small">🗑️ Eliminar</a>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="6" style="padding: 0;">
                                        <input type="checkbox" id="detail-3" class="detail-toggle">
                                        <div class="detail-content">
                                            <div class="detail-box">
                                                <div class="detail-grid">
                                                    <div class="detail-image-box">
                                                        <img src="https://via.placeholder.com/150x150?text=Vaso" alt="Vaso Cervecero">
                                                    </div>
                                                    <div class="detail-info">
                                                        <h3>Vaso Cervecero</h3>
                                                        <div class="detail-item">
                                                            <strong>ID:</strong>
                                                            <span>#003</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Categoría:</strong>
                                                            <span>Vasos y Jarras</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Marca:</strong>
                                                            <span>Generic</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Precio:</strong>
                                                            <span class="price">S/. 8.00</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Descripción:</strong>
                                                            <span>Vaso para cerveza de 500ml</span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                </tr>

                                <!-- Producto 4 -->
                                <tr>
                                    <td><strong>#004</strong></td>
                                    <td>
                                        <img src="https://via.placeholder.com/50x50?text=Pisco+Sour" alt="Pisco Sour" class="product-image">
                                    </td>
                                    <td><strong>Pisco Sour</strong></td>
                                    <td>Cócteles</td>
                                    <td class="price">S/. 28.00</td>
                                    <td>
                                        <div class="actions-cell">
                                            <input type="checkbox" id="detail-4" class="detail-toggle">
                                            <label for="detail-4" class="btn btn-view btn-small">👁️ Ver</label>
                                            <a href="#editar-4" class="btn btn-edit btn-small">✏️ Editar</a>
                                            <a href="#eliminar-4" class="btn btn-delete btn-small">🗑️ Eliminar</a>
                                        </div>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="6" style="padding: 0;">
                                        <input type="checkbox" id="detail-4" class="detail-toggle">
                                        <div class="detail-content">
                                            <div class="detail-box">
                                                <div class="detail-grid">
                                                    <div class="detail-image-box">
                                                        <img src="https://via.placeholder.com/150x150?text=Pisco+Sour" alt="Pisco Sour">
                                                    </div>
                                                    <div class="detail-info">
                                                        <h3>Pisco Sour</h3>
                                                        <div class="detail-item">
                                                            <strong>ID:</strong>
                                                            <span>#004</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Categoría:</strong>
                                                            <span>Cócteles</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Marca:</strong>
                                                            <span>Casa del Pisco</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Precio:</strong>
                                                            <span class="price">S/. 28.00</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <strong>Descripción:</strong>
                                                            <span>Cóctel tradicional peruano</span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                </tr>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>