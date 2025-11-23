<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inventario de Productos - Tiendita</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="container">
            <h1>Inventario de Productos</h1>
            <p>Sistema de Gestión de Inventario - Tiendita</p>
        </div>
    </header>

    <!-- Navigation -->
    <nav class="nav">
        <div class="container">
            <ul>
                <li><a href="${pageContext.request.contextPath}/productos?action=listar">Lista de Productos</a></li>
                <li><a href="${pageContext.request.contextPath}/productos?action=nuevo">Agregar Producto</a></li>
                <li><a href="${pageContext.request.contextPath}/productos?action=buscar">Buscar Productos</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <!-- Messages -->
        <c:if test="${not empty mensaje}">
            <div class="alert alert-success">${mensaje}</div>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>


        <!-- Products List -->
        <div class="card">
            <div class="card-header">
                <h2>Lista de Productos</h2>
            </div>
            <div class="card-body">
                <c:choose>
                    <c:when test="${empty productos}">
                        <div class="empty-state">
                            <h3>Comienza listando los productos</h3>
                            <a href="${pageContext.request.contextPath}/productos?action=listar" class="active btn btn-primary">
                                Ver la lista de productos
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="table-responsive">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>ID</th>
                                        <th>Nombre</th>
                                        <th>Categoría</th>
                                        <th>Precio</th>
                                        <th>Stock</th>
                                        <th>Fecha Creación</th>
                                        <th>Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="producto" items="${productos}">
                                        <tr>
                                            <td>${producto.id}</td>
                                            <td>
                                                <strong>${producto.nombre}</strong>
                                                <c:if test="${not empty producto.descripcion}">
                                                    <br><small style="color: #666;">${producto.descripcion}</small>
                                                </c:if>
                                            </td>
                                            <td>
                                                <span class="category-badge">${producto.categoria}</span>
                                            </td>
                                            <td class="precio">
                                                $<fmt:formatNumber value="${producto.precio}" pattern="#,##0.00"/>
                                            </td>
                                            <td>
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
                                            <td>
                                                <fmt:formatDate value="${producto.fechaCreacion}" pattern="dd/MM/yyyy"/>
                                            </td>
                                            <td class="actions">
                                                <a href="${pageContext.request.contextPath}/productos?action=ver&id=${producto.id}" 
                                                   class="btn btn-secondary btn-sm" title="Ver detalles">👁️</a>
                                                <a href="${pageContext.request.contextPath}/productos?action=editar&id=${producto.id}" 
                                                   class="btn btn-warning btn-sm" title="Editar">✏️</a>
                                                <a href="${pageContext.request.contextPath}/productos?action=eliminar&id=${producto.id}" 
                                                   class="btn btn-danger btn-sm" title="Eliminar"
                                                   onclick="return confirm('¿Está seguro que desea eliminar este producto?')">🗑️</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                        
                        <!-- Quick Actions -->
                        <div style="margin-top: 20px; text-align: center;">
                            <a href="${pageContext.request.contextPath}/productos?action=nuevo" class="btn btn-success">
                                Agregar Nuevo Producto
                            </a>
                            <a href="${pageContext.request.contextPath}/productos?action=buscar" class="btn btn-primary">
                                Buscar Productos
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 Brayan-chan Sistema de Inventario - Tiendita</p>
        </div>
    </footer>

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
    </script>
</body>
</html>