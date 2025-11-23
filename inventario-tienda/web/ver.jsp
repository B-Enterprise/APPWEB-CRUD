<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inventario Tiendita</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <style>
        .active {
            background-color: #3498db;
        }
    </style>
    <!-- Header -->
    <header class="header">
        <div class="container">
            <h1>Detalles del Producto</h1>
            <p>Información completa del producto</p>
        </div>
    </header>

    <!-- Navigation -->
    <nav class="nav">
        <div class="container">
            <ul>
                <li><a style="background-color: #3498db;" href="${pageContext.request.contextPath}/productos?action=listar">Lista de Productos</a></li>
                <li><a href="${pageContext.request.contextPath}/productos?action=nuevo">Agregar Producto</a></li>
                <li><a href="${pageContext.request.contextPath}/productos?action=buscar">Buscar Productos</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <!-- Messages -->
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <c:if test="${not empty producto}">
            <!-- Product Details -->
            <div class="card">
                <div class="card-header">
                    <h2>${producto.nombre}</h2>
                    <p style="margin-top: 10px; color: #666;">
                        <span class="category-badge">${producto.categoria}</span>
                    </p>
                </div>
                <div class="card-body">
                    <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 30px;">
                        
                        <!-- Basic Information -->
                        <div>
                            <h3 style="margin-bottom: 15px; color: #495057;">📋 Información Básica</h3>
                            <table style="width: 100%; border-collapse: collapse;">
                                <tr>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold;">ID:</td>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee;">${producto.id}</td>
                                </tr>
                                <tr>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold;">Nombre:</td>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee;">${producto.nombre}</td>
                                </tr>
                                <tr>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold;">Categoría:</td>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee;">${producto.categoria}</td>
                                </tr>
                                <tr>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold; vertical-align: top;">Descripción:</td>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee;">
                                        <c:choose>
                                            <c:when test="${not empty producto.descripcion}">
                                                ${producto.descripcion}
                                            </c:when>
                                            <c:otherwise>
                                                <em style="color: #999;">Sin descripción</em>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </table>
                        </div>
                        
                        <!-- Commercial Information -->
                        <div>
                            <h3 style="margin-bottom: 15px; color: #495057;">💰 Información Comercial</h3>
                            <table style="width: 100%; border-collapse: collapse;">
                                <tr>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold;">Precio:</td>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee;">
                                        <span class="precio">$<fmt:formatNumber value="${producto.precio}" pattern="#,##0.00"/></span>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold;">Stock Actual:</td>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee;">
                                        <span class="
                                            <c:choose>
                                                <c:when test="${producto.stock > 20}">stock-alto</c:when>
                                                <c:when test="${producto.stock > 10}">stock-medio</c:when>
                                                <c:otherwise>stock-bajo</c:otherwise>
                                            </c:choose>
                                        ">
                                            ${producto.stock} unidades
                                        </span>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold;">Estado:</td>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee;">
                                        <c:choose>
                                            <c:when test="${producto.stock > 0}">
                                                <span style="color: #27ae60; font-weight: bold;">✅ Disponible</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: #e74c3c; font-weight: bold;">❌ Sin Stock</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                                <tr>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee; font-weight: bold;">Valor Total:</td>
                                    <td style="padding: 10px; border-bottom: 1px solid #eee;">
                                        <span class="precio">$<fmt:formatNumber value="${producto.precio * producto.stock}" pattern="#,##0.00"/></span>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>
                    
                    <!-- Dates Information -->
                    <div style="margin-top: 30px;">
                        <h3 style="margin-bottom: 15px; color: #495057;">📅 Información de Fechas</h3>
                        <div style="background: #f8f9fa; padding: 20px; border-radius: 5px;">
                            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px;">
                                <div>
                                    <strong>Fecha de Creación:</strong><br>
                                    <fmt:formatDate value="${producto.fechaCreacion}" pattern="dd/MM/yyyy"/>
                                    a las <fmt:formatDate value="${producto.fechaCreacion}" pattern="HH:mm"/>
                                </div>
                                <div>
                                    <strong>Última Actualización:</strong><br>
                                    <fmt:formatDate value="${producto.fechaActualizacion}" pattern="dd/MM/yyyy"/>
                                    a las <fmt:formatDate value="${producto.fechaActualizacion}" pattern="HH:mm"/>
                                </div>
                                <div>
                                    <strong>Tiempo en Inventario:</strong><br>
                                    <c:set var="diasEnInventario" value="${(System.currentTimeMillis() - producto.fechaCreacion.time) / (1000 * 60 * 60 * 24)}" />
                                    <fmt:formatNumber value="${diasEnInventario}" pattern="#"/> días
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Stock Alert -->
                    <c:if test="${producto.stock <= 10}">
                        <div style="margin-top: 20px;">
                            <div class="alert alert-${producto.stock == 0 ? 'error' : 'info'}">
                                <c:choose>
                                    <c:when test="${producto.stock == 0}">
                                        <strong>⚠️ Sin Stock:</strong> Este producto no tiene existencias disponibles
                                    </c:when>
                                    <c:when test="${producto.stock <= 5}">
                                        <strong>⚠️ Stock Crítico:</strong> Quedan pocas existencias de este producto (${producto.stock} unidades)
                                    </c:when>
                                    <c:otherwise>
                                        <strong>📊 Stock Bajo:</strong> Este producto tiene stock limitado (${producto.stock} unidades)
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>
            
            <!-- Actions -->
            <div class="card">
                <div class="card-header">
                    <h2>🛠️ Acciones Disponibles</h2>
                </div>
                <div class="card-body" style="text-align: center;">
                    <a href="${pageContext.request.contextPath}/productos?action=editar&id=${producto.id}" 
                       class="btn btn-warning">
                        ✏️ Editar Producto
                    </a>
                    <a href="${pageContext.request.contextPath}/productos?action=listar" 
                       class="btn btn-primary">
                        📋 Volver a la Lista
                    </a>
                    <a href="${pageContext.request.contextPath}/productos?action=nuevo" 
                       class="btn btn-success">
                        ➕ Agregar Nuevo Producto
                    </a>
                    <a href="javascript:window.print()" 
                       class="btn btn-secondary">
                        🖨️ Imprimir Detalles
                    </a>
                </div>
            </div>
            
            <!-- Delete Section -->
            <div class="card" style="border-left: 4px solid #e74c3c;">
                <div class="card-header" style="background-color: #ffebee;">
                    <h2 style="color: #c62828;">⚠️ Zona de Peligro</h2>
                </div>
                <div class="card-body">
                    <p style="color: #666; margin-bottom: 15px;">
                        Eliminar este producto lo removerá permanentemente del inventario. Esta acción no se puede deshacer.
                    </p>
                    <a href="${pageContext.request.contextPath}/productos?action=eliminar&id=${producto.id}" 
                       class="btn btn-danger"
                       onclick="return confirm('¿Está absolutamente seguro que desea eliminar este producto?\\n\\nProducto: ${producto.nombre}\\nStock: ${producto.stock} unidades\\nValor: $${producto.precio * producto.stock}\\n\\nEsta acción no se puede deshacer.')">
                        🗑️ Eliminar Producto
                    </a>
                </div>
            </div>
        </c:if>
        
        <c:if test="${empty producto}">
            <div class="card">
                <div class="card-body">
                    <div class="empty-state">
                        <h3>Producto no encontrado</h3>
                        <p>El producto que intenta ver no existe o ha sido eliminado</p>
                        <a href="${pageContext.request.contextPath}/productos?action=listar" class="btn btn-primary">
                            📋 Volver a la Lista
                        </a>
                        <a href="${pageContext.request.contextPath}/productos?action=buscar" class="btn btn-secondary">
                            🔍 Buscar Productos
                        </a>
                    </div>
                </div>
            </div>
        </c:if>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 Brayan-chan Sistema de Inventario - Tiendita</p>
        </div>
    </footer>

    <style>
        @media print {
            .nav, .footer, .card:last-child, .card:nth-last-child(2) {
                display: none !important;
            }
            
            .container {
                max-width: 100% !important;
                margin: 0 !important;
                padding: 10px !important;
            }
            
            .card {
                box-shadow: none !important;
                border: 1px solid #ddd !important;
            }
        }
    </style>

    <script>
        // Auto-hide alerts after 5 seconds
        setTimeout(function() {
            var alerts = document.querySelectorAll('.alert');
            alerts.forEach(function(alert) {
                alert.style.transition = 'opacity 0.5s';
                alert.style.opacity = '0';
                setTimeout(function() {
                    alert.style.display = 'none';
                }, 500);
            });
        }, 5000);

        // Copy product info to clipboard
        function copyProductInfo() {
            var info = 'Producto: ${producto.nombre}\n';
            info += 'ID: ${producto.id}\n';
            info += 'Categoría: ${producto.categoria}\n';
            info += 'Precio: $${producto.precio}\n';
            info += 'Stock: ${producto.stock} unidades\n';
            
            if (navigator.clipboard) {
                navigator.clipboard.writeText(info).then(function() {
                    alert('Información del producto copiada al portapapeles');
                });
            }
        }

        // Keyboard shortcuts
        document.addEventListener('keydown', function(e) {
            if (e.altKey) {
                switch(e.key) {
                    case 'e':
                        e.preventDefault();
                        document.querySelector('a[href*="editar"]').click();
                        break;
                    case 'l':
                        e.preventDefault();
                        document.querySelector('a[href*="listar"]').click();
                        break;
                    case 'p':
                        e.preventDefault();
                        window.print();
                        break;
                }
            }
        });
    </script>
</body>
</html>