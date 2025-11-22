<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inventario - Taberna del Monkey</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/inventario.css">
</head>
<body>
    <nav class="navbar">
        <div class="nav-content">
            <a href="${pageContext.request.contextPath}/" class="logo">
                🍺 Taberna del Monkey
            </a>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/productos">Productos</a></li>
                <li><a href="${pageContext.request.contextPath}/inventario" class="active" >Inventario</a></li>
                <li><a href="${pageContext.request.contextPath}/ventas">Registro de Ventas</a></li>
                <li><a href="${pageContext.request.contextPath}/tipoProducto">Tipos de Producto</a></li>
                <li><a href="${pageContext.request.contextPath}/metricas">Métricas</a></li>
                <li><a href="${pageContext.request.contextPath}/" class="logout">Cerrar Sesión</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <!-- Header -->
        <header class="header">
            <h1>📊 Gestión de Inventario</h1>
            <p class="subtitle">Control de Stock y Movimientos</p>
        </header>

        <!-- Alertas -->
        <div class="alertas-container">
            <%-- Mostrar alertas dinámicas si existen --%>
            <%
            // Aquí puedes agregar lógica para mostrar alertas desde el servidor
            if (request.getAttribute("alertas") != null) {
                java.util.List<String> alertas = (java.util.List<String>) request.getAttribute("alertas");
                for (String alerta : alertas) {
            %>
                <div class="alerta">
                    <div class="alerta-icon">⚠️</div>
                    <div class="alerta-content">
                        <h4>Alerta de Stock</h4>
                        <p><%= alerta %></p>
                    </div>
                </div>
            <%
                }
            } else {
            %>
            <div class="alerta">
                <div class="alerta-icon">⚠️</div>
                <div class="alerta-content">
                    <h4>Alerta de Stock Bajo</h4>
                    <p><strong>Coca Cola</strong> tiene solo 5 unidades</p>
                </div>
            </div>
            <div class="alerta">
                <div class="alerta-icon">🔴</div>
                <div class="alerta-content">
                    <h4>Alerta de Stock Agotado</h4>
                    <p><strong>Chicha Morada</strong> está AGOTADO</p>
                </div>
            </div>
            <% } %>
        </div>

        <!-- Estadísticas -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">📦</div>
                <div class="stat-info">
                    <h3><%= request.getAttribute("totalProductos") != null ? request.getAttribute("totalProductos") : "6" %></h3>
                    <p>Total Productos</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">✅</div>
                <div class="stat-info">
                    <h3><%= request.getAttribute("stockTotal") != null ? request.getAttribute("stockTotal") : "113" %></h3>
                    <p>Stock Total</p>
                </div>
            </div>
            <div class="stat-card warning">
                <div class="stat-icon">⚠️</div>
                <div class="stat-info">
                    <h3><%= request.getAttribute("stockBajo") != null ? request.getAttribute("stockBajo") : "2" %></h3>
                    <p>Bajo Stock</p>
                </div>
            </div>
            <div class="stat-card danger">
                <div class="stat-icon">🔴</div>
                <div class="stat-info">
                    <h3><%= request.getAttribute("stockAgotado") != null ? request.getAttribute("stockAgotado") : "1" %></h3>
                    <p>Agotados</p>
                </div>
            </div>
        </div>

        <!-- Registrar Entradas -->
        <section class="section-card">
            <h2 class="section-title">➕ Registrar Entradas de Stock</h2>

            <form action="${pageContext.request.contextPath}/RegistrarEntradaServlet" method="post">
                <div class="registros-container">
                    <div class="registro-item">
                        <div class="registro-header">
                            <span class="registro-numero">📦 Registro #1</span>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <label>Producto *</label>
                                <select name="productoId" required>
                                    <option value="">Seleccionar...</option>
                                    <option value="1">Pisco Quebranta (Stock: 25) - S/. 45.00</option>
                                    <option value="2">Coca Cola (Stock: 5) - S/. 3.50</option>
                                    <option value="3">Vaso Cervecero (Stock: 50) - S/. 8.00</option>
                                    <option value="4">Pisco Sour (Stock: 30) - S/. 28.00</option>
                                    <option value="5">Chicha Morada (Stock: 0) - S/. 22.00</option>
                                    <option value="6">Cerveza Pilsen (Stock: 3) - S/. 14.00</option>
                                </select>
                            </div>
                            <div class="form-group">
                                <label>Cantidad *</label>
                                <input type="number" name="cantidad" min="1" placeholder="0" required>
                            </div>
                            <div class="form-group">
                                <label>Motivo</label>
                                <select name="motivo">
                                    <option>Compra</option>
                                    <option>Reposición</option>
                                    <option>Devolución</option>
                                    <option>Ajuste</option>
                                    <option>Otro</option>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <label>Notas</label>
                            <textarea name="notas" rows="2" placeholder="Notas adicionales..."></textarea>
                        </div>
                    </div>
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        <span>💾</span>
                        Registrar Entradas
                    </button>
                    <button type="reset" class="btn btn-secondary">
                        🔄 Limpiar
                    </button>
                </div>
            </form>
        </section>

        <!-- Stock Actual -->
        <section class="section-card">
            <div class="section-header">
                <h2 class="section-title">📦 Stock Actual</h2>
                <div class="search-box">
                    <form action="${pageContext.request.contextPath}/inventario" method="get">
                        <input type="text" name="busqueda" placeholder="🔍 Buscar..."
                               value="<%= request.getParameter("busqueda") != null ? request.getParameter("busqueda") : "" %>">
                    </form>
                </div>
            </div>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Producto</th>
                            <th>Categoría</th>
                            <th>Stock</th>
                            <th>Precio</th>
                            <th>Valor Total</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%-- Aquí irían los productos dinámicos desde la base de datos --%>
                        <tr>
                            <td><strong>#001</strong></td>
                            <td>Pisco Quebranta</td>
                            <td>Licores</td>
                            <td><strong>25</strong></td>
                            <td>S/. 45.00</td>
                            <td class="precio">S/. 1,125.00</td>
                            <td><span class="badge badge-disponible">Disponible</span></td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/producto?id=1&action=ver" class="btn-action btn-ver">👁️ Ver</a>
                                    <a href="${pageContext.request.contextPath}/producto?id=1&action=editar" class="btn-action btn-editar">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/EliminarProductoServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="1">
                                        <button type="submit" class="btn-action btn-eliminar" onclick="return confirm('¿Está seguro de eliminar este producto?')">🗑️ Eliminar</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>#002</strong></td>
                            <td>Coca Cola</td>
                            <td>Gaseosas</td>
                            <td><strong>5</strong></td>
                            <td>S/. 3.50</td>
                            <td class="precio">S/. 17.50</td>
                            <td><span class="badge badge-bajo-stock">Bajo Stock</span></td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/producto?id=2&action=ver" class="btn-action btn-ver">👁️ Ver</a>
                                    <a href="${pageContext.request.contextPath}/producto?id=2&action=editar" class="btn-action btn-editar">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/EliminarProductoServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="2">
                                        <button type="submit" class="btn-action btn-eliminar" onclick="return confirm('¿Está seguro de eliminar este producto?')">🗑️ Eliminar</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>#003</strong></td>
                            <td>Vaso Cervecero</td>
                            <td>Vasos y Jarras</td>
                            <td><strong>50</strong></td>
                            <td>S/. 8.00</td>
                            <td class="precio">S/. 400.00</td>
                            <td><span class="badge badge-disponible">Disponible</span></td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/producto?id=3&action=ver" class="btn-action btn-ver">👁️ Ver</a>
                                    <a href="${pageContext.request.contextPath}/producto?id=3&action=editar" class="btn-action btn-editar">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/EliminarProductoServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="3">
                                        <button type="submit" class="btn-action btn-eliminar" onclick="return confirm('¿Está seguro de eliminar este producto?')">🗑️ Eliminar</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>#004</strong></td>
                            <td>Pisco Sour</td>
                            <td>Cócteles</td>
                            <td><strong>30</strong></td>
                            <td>S/. 28.00</td>
                            <td class="precio">S/. 840.00</td>
                            <td><span class="badge badge-disponible">Disponible</span></td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/producto?id=4&action=ver" class="btn-action btn-ver">👁️ Ver</a>
                                    <a href="${pageContext.request.contextPath}/producto?id=4&action=editar" class="btn-action btn-editar">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/EliminarProductoServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="4">
                                        <button type="submit" class="btn-action btn-eliminar" onclick="return confirm('¿Está seguro de eliminar este producto?')">🗑️ Eliminar</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>#005</strong></td>
                            <td>Chicha Morada</td>
                            <td>Bebidas Calientes</td>
                            <td><strong>0</strong></td>
                            <td>S/. 22.00</td>
                            <td class="precio">S/. 0.00</td>
                            <td><span class="badge badge-agotado">Agotado</span></td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/producto?id=5&action=ver" class="btn-action btn-ver">👁️ Ver</a>
                                    <a href="${pageContext.request.contextPath}/producto?id=5&action=editar" class="btn-action btn-editar">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/EliminarProductoServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="5">
                                        <button type="submit" class="btn-action btn-eliminar" onclick="return confirm('¿Está seguro de eliminar este producto?')">🗑️ Eliminar</button>
                                    </form>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>#006</strong></td>
                            <td>Cerveza Pilsen</td>
                            <td>Cervezas</td>
                            <td><strong>3</strong></td>
                            <td>S/. 14.00</td>
                            <td class="precio">S/. 42.00</td>
                            <td><span class="badge badge-bajo-stock">Bajo Stock</span></td>
                            <td>
                                <div class="action-buttons">
                                    <a href="${pageContext.request.contextPath}/producto?id=6&action=ver" class="btn-action btn-ver">👁️ Ver</a>
                                    <a href="${pageContext.request.contextPath}/producto?id=6&action=editar" class="btn-action btn-editar">✏️ Editar</a>
                                    <form action="${pageContext.request.contextPath}/EliminarProductoServlet" method="post" style="display:inline;">
                                        <input type="hidden" name="id" value="6">
                                        <button type="submit" class="btn-action btn-eliminar" onclick="return confirm('¿Está seguro de eliminar este producto?')">🗑️ Eliminar</button>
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