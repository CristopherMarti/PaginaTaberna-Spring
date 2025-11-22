<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ventas - Taberna del Monkey</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/ventas.css">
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
                <li><a href="${pageContext.request.contextPath}/ventas" class="active">Registro de Ventas</a></li>
                <li><a href="${pageContext.request.contextPath}/tipoProducto">Tipos de Producto</a></li>
                <li><a href="${pageContext.request.contextPath}/metricas">Métricas</a></li>
                <li><a href="${pageContext.request.contextPath}/" class="logout">Cerrar Sesión</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <header class="header">
            <h1>💰 Registro de Ventas</h1>
            <p class="subtitle">Control y seguimiento de transacciones</p>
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
                <div class="stat-icon">💵</div>
                <div class="stat-info">
                    <h3>S/. <%= request.getAttribute("ventasHoy") != null ? request.getAttribute("ventasHoy") : "126.00" %></h3>
                    <p>Ventas de Hoy</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">📊</div>
                <div class="stat-info">
                    <h3><%= request.getAttribute("transacciones") != null ? request.getAttribute("transacciones") : "3" %></h3>
                    <p>Transacciones</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">📈</div>
                <div class="stat-info">
                    <h3>S/. <%= request.getAttribute("promedio") != null ? request.getAttribute("promedio") : "42.00" %></h3>
                    <p>Promedio</p>
                </div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🏆</div>
                <div class="stat-info">
                    <h3><%= request.getAttribute("masVendido") != null ? request.getAttribute("masVendido") : "Pisco Sour" %></h3>
                    <p>Más Vendido</p>
                </div>
            </div>
        </div>

        <!-- Registrar Ventas -->
        <section class="section-card">
            <h2 class="section-title">➕ Registrar Ventas</h2>

            <form action="${pageContext.request.contextPath}/RegistrarVentaServlet" method="post">
                <div class="registro-item">
                    <div class="registro-header">
                        <span class="registro-numero">💰 Venta #1</span>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Producto *</label>
                            <select name="productoId" id="productoSelect" required onchange="calcularTotal()">
                                <option value="">Seleccionar...</option>
                                <option value="1" data-precio="45.00">Pisco Quebranta - S/. 45.00 (Stock: 25)</option>
                                <option value="2" data-precio="3.50">Coca Cola - S/. 3.50 (Stock: 5)</option>
                                <option value="3" data-precio="8.00">Vaso Cervecero - S/. 8.00 (Stock: 50)</option>
                                <option value="4" data-precio="28.00">Pisco Sour - S/. 28.00 (Stock: 30)</option>
                                <option value="5" data-precio="22.00">Chicha Morada - S/. 22.00 (Stock: 20)</option>
                                <option value="6" data-precio="14.00">Cerveza Pilsen - S/. 14.00 (Stock: 40)</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Cantidad *</label>
                            <input type="number" name="cantidad" id="cantidadInput" min="1" value="1" required onchange="calcularTotal()">
                        </div>
                        <div class="form-group">
                            <label>Método de Pago *</label>
                            <select name="metodoPago" required>
                                <option>Efectivo</option>
                                <option>Tarjeta</option>
                                <option>Yape</option>
                                <option>Plin</option>
                            </select>
                        </div>
                    </div>
                    <div class="registro-resumen">
                        <div class="resumen-mini">
                            <span>Total:</span>
                            <strong id="totalDisplay">S/. 0.00</strong>
                        </div>
                    </div>
                    <input type="hidden" name="total" id="totalHidden" value="0">
                </div>

                <div class="form-actions">
                    <button type="submit" class="btn btn-primary">
                        <span class="btn-icon">💾</span>
                        Registrar Ventas
                    </button>
                    <button type="reset" class="btn btn-secondary" onclick="resetTotal()">
                        🔄 Limpiar
                    </button>
                </div>
            </form>
        </section>

        <!-- Historial -->
        <section class="section-card">
            <div class="section-header">
                <h2 class="section-title">📋 Historial de Ventas</h2>
                <div class="filter-group">
                    <form action="${pageContext.request.contextPath}/ventas" method="get" style="display: contents;">
                        <input type="text" name="busqueda" placeholder="🔍 Buscar..."
                               value="<%= request.getParameter("busqueda") != null ? request.getParameter("busqueda") : "" %>">
                        <select name="metodoPago">
                            <option value="">Todos los métodos</option>
                            <option value="Efectivo" <%= "Efectivo".equals(request.getParameter("metodoPago")) ? "selected" : "" %>>Efectivo</option>
                            <option value="Tarjeta" <%= "Tarjeta".equals(request.getParameter("metodoPago")) ? "selected" : "" %>>Tarjeta</option>
                            <option value="Yape" <%= "Yape".equals(request.getParameter("metodoPago")) ? "selected" : "" %>>Yape</option>
                            <option value="Plin" <%= "Plin".equals(request.getParameter("metodoPago")) ? "selected" : "" %>>Plin</option>
                        </select>
                        <input type="date" name="fecha"
                               value="<%= request.getParameter("fecha") != null ? request.getParameter("fecha") : "" %>">
                        <button type="submit" class="btn btn-small">Filtrar</button>
                    </form>
                </div>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Fecha/Hora</th>
                            <th>Producto</th>
                            <th>Cantidad</th>
                            <th>Precio Unit.</th>
                            <th>Total</th>
                            <th>Método</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%-- Aquí irían las ventas dinámicas desde la base de datos --%>
                        <%-- Por ahora, muestro datos estáticos de ejemplo --%>
                        <tr>
                            <td><strong>V001</strong></td>
                            <td>2025-10-17 18:30</td>
                            <td>Pisco Sour</td>
                            <td>3</td>
                            <td>S/. 28.00</td>
                            <td class="precio">S/. 84.00</td>
                            <td>Efectivo</td>
                            <td><span class="badge badge-completado">Completado</span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/venta?id=1&action=ver" class="btn btn-view btn-small">
                                    👁️ Ver
                                </a>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>V002</strong></td>
                            <td>2025-10-17 18:45</td>
                            <td>Cerveza Pilsen</td>
                            <td>1</td>
                            <td>S/. 14.00</td>
                            <td class="precio">S/. 14.00</td>
                            <td>Tarjeta</td>
                            <td><span class="badge badge-completado">Completado</span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/venta?id=2&action=ver" class="btn btn-view btn-small">
                                    👁️ Ver
                                </a>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>V003</strong></td>
                            <td>2025-10-17 19:15</td>
                            <td>Pisco Sour</td>
                            <td>1</td>
                            <td>S/. 28.00</td>
                            <td class="precio">S/. 28.00</td>
                            <td>Efectivo</td>
                            <td><span class="badge badge-completado">Completado</span></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/venta?id=3&action=ver" class="btn btn-view btn-small">
                                    👁️ Ver
                                </a>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </section>
    </div>

    <%-- Script para calcular el total de la venta --%>
    <script>
        function calcularTotal() {
            const select = document.getElementById('productoSelect');
            const cantidad = document.getElementById('cantidadInput').value;
            const selectedOption = select.options[select.selectedIndex];

            if (selectedOption.value && cantidad) {
                const precio = parseFloat(selectedOption.getAttribute('data-precio'));
                const total = precio * parseInt(cantidad);

                document.getElementById('totalDisplay').textContent = 'S/. ' + total.toFixed(2);
                document.getElementById('totalHidden').value = total.toFixed(2);
            } else {
                resetTotal();
            }
        }

        function resetTotal() {
            document.getElementById('totalDisplay').textContent = 'S/. 0.00';
            document.getElementById('totalHidden').value = '0';
        }
    </script>
</body>
</html>