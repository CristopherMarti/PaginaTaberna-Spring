<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Métricas - Taberna del Monkey</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/metricas.css">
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
                <li><a href="${pageContext.request.contextPath}/tipoProducto">Tipos de Producto</a></li>
                <li><a href="${pageContext.request.contextPath}/metricas"  class="active" >Métricas</a></li>
                <li><a href="${pageContext.request.contextPath}/" class="logout">Cerrar Sesión</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <!-- Header -->
        <div class="header">
            <h1>📈 Reportes y Estadísticas</h1>
            <p class="subtitle">Análisis de ventas y métricas del negocio</p>
        </div>

        <!-- Métricas del Día -->
        <div class="metrics-section">
            <h2 class="section-title">📊 Métricas Generales</h2>
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon">💰</div>
                    <div class="stat-info">
                        <p>Ventas Totales</p>
                        <h3>S/. <%= request.getAttribute("ventasTotales") != null ? request.getAttribute("ventasTotales") : "5,424.50" %></h3>
                        <span class="stat-detail"><%= request.getAttribute("numTransacciones") != null ? request.getAttribute("numTransacciones") : "30" %> transacciones</span>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">📈</div>
                    <div class="stat-info">
                        <p>Promedio por Venta</p>
                        <h3>S/. <%= request.getAttribute("promedioVenta") != null ? request.getAttribute("promedioVenta") : "180.82" %></h3>
                        <span class="stat-detail">Calculado en tiempo real</span>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">🏆</div>
                    <div class="stat-info">
                        <p>Producto más Vendido</p>
                        <h3><%= request.getAttribute("productoMasVendido") != null ? request.getAttribute("productoMasVendido") : "Pisco Sour" %></h3>
                        <span class="stat-detail"><%= request.getAttribute("unidadesVendidas") != null ? request.getAttribute("unidadesVendidas") : "80" %> unidades</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Gráficas Principales -->
        <div class="charts-section">
            <h2 class="section-title">📊 Análisis de Ventas</h2>

            <div class="charts-grid">
                <!-- Gráfica 1: Ingresos Mensuales -->
                <div class="chart-card">
                    <h3>💰 Ingresos Mensuales 2025</h3>
                    <p class="chart-description">Total de ingresos por mes en soles (S/.)</p>
                    <div class="chart-wrapper">
                        <div class="chart-placeholder">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <polyline points="3 17 9 11 13 15 21 7"></polyline>
                                <polyline points="21 7 16 7 16 12"></polyline>
                            </svg>
                            <p><strong>Gráfico de Líneas</strong><br>Evolución de ingresos mensuales</p>
                            <%-- Aquí se puede integrar una librería de gráficos como Chart.js o Google Charts --%>
                        </div>
                    </div>
                </div>

                <!-- Gráfica 2: Número de Transacciones -->
                <div class="chart-card">
                    <h3>📊 Número de Transacciones por Mes</h3>
                    <p class="chart-description">Cantidad de ventas realizadas cada mes</p>
                    <div class="chart-wrapper">
                        <div class="chart-placeholder">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <rect x="3" y="3" width="18" height="18" rx="2" ry="2"></rect>
                                <line x1="3" y1="9" x2="21" y2="9"></line>
                                <line x1="9" y1="21" x2="9" y2="9"></line>
                            </svg>
                            <p><strong>Gráfico de Barras</strong><br>Transacciones por mes</p>
                        </div>
                    </div>
                </div>

                <!-- Gráfica 3: Ventas por Categoría -->
                <div class="chart-card">
                    <h3>🏷️ Ventas por Categoría (Cantidad)</h3>
                    <p class="chart-description">Unidades vendidas por categoría a lo largo de los meses</p>
                    <div class="chart-wrapper">
                        <div class="chart-placeholder">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <polyline points="23 6 13.5 15.5 8.5 10.5 1 18"></polyline>
                                <polyline points="17 6 23 6 23 12"></polyline>
                            </svg>
                            <p><strong>Gráfico Multi-línea</strong><br>Ventas por categoría</p>
                        </div>
                    </div>
                </div>

                <!-- Gráfica 4: Top Productos por Mes -->
                <div class="chart-card">
                    <h3>🏆 Top 5 Productos Más Vendidos por Mes</h3>
                    <p class="chart-description">Productos más populares distribuidos mensualmente</p>
                    <div class="chart-wrapper">
                        <div class="chart-placeholder">
                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                <line x1="18" y1="20" x2="18" y2="10"></line>
                                <line x1="12" y1="20" x2="12" y2="4"></line>
                                <line x1="6" y1="20" x2="6" y2="14"></line>
                            </svg>
                            <p><strong>Gráfico de Barras Agrupadas</strong><br>Top 5 productos por mes</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Tabla Resumen -->
        <div class="summary-section">
            <h2 class="section-title">📋 Resumen General</h2>
            <div class="summary-grid">
                <div class="summary-card">
                    <h4>💵 Ingresos Totales 2025</h4>
                    <div class="summary-value">S/. <%= request.getAttribute("ingresosTotales") != null ? request.getAttribute("ingresosTotales") : "5,424.50" %></div>
                </div>
                <div class="summary-card">
                    <h4>📊 Total de Ventas 2025</h4>
                    <div class="summary-value"><%= request.getAttribute("totalVentas") != null ? request.getAttribute("totalVentas") : "30" %></div>
                </div>
                <div class="summary-card">
                    <h4>📦 Productos Activos</h4>
                    <div class="summary-value"><%= request.getAttribute("productosActivos") != null ? request.getAttribute("productosActivos") : "6" %></div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>