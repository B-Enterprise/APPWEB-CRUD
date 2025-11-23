<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Buscar Productos - Inventario Tiendita</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="container">
            <h1>Buscar Productos</h1>
            <p>Encuentre productos por nombre o categoría</p>
        </div>
    </header>

    <!-- Navigation -->
    <nav class="nav">
        <div class="container">
            <ul>
                <li><a href="${pageContext.request.contextPath}/productos?action=listar">Lista de Productos</a></li>
                <li><a href="${pageContext.request.contextPath}/productos?action=nuevo">Agregar Producto</a></li>
                <li><a href="${pageContext.request.contextPath}/productos?action=buscar" class="active">Buscar Productos</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <!-- Messages -->
        <c:if test="${not empty mensaje}">
            <div class="alert alert-info">${mensaje}</div>
        </c:if>
        
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <!-- Search Form -->
        <div class="card">
            <div class="card-header">
                <h2>🔍 Criterios de Búsqueda</h2>
            </div>
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/productos" method="post" id="busquedaForm">
                    <input type="hidden" name="action" value="buscar">
                    
                    <div class="search-container">
                        <div class="search-form">
                            <div class="search-input">
                                <label for="termino">Término de búsqueda</label>
                                <input type="text" 
                                       id="termino" 
                                       name="termino" 
                                       class="form-control" 
                                       placeholder="Ingrese nombre del producto o deje vacío para mostrar todos"
                                       value="${terminoBusqueda}">
                            </div>
                            
                            <div class="search-select">
                                <label for="tipoBusqueda">Buscar por</label>
                                <select id="tipoBusqueda" name="tipoBusqueda" class="form-control">
                                    <option value="nombre" ${tipoBusqueda == 'nombre' ? 'selected' : ''}>Nombre</option>
                                    <option value="categoria" ${tipoBusqueda == 'categoria' ? 'selected' : ''}>Categoría</option>
                                </select>
                            </div>
                            
                            <div>
                                <label>&nbsp;</label>
                                <button type="submit" class="btn btn-primary">
                                    🔍 Buscar
                                </button>
                            </div>
                        </div>
                    </div>
                </form>
                
                <!-- Quick Category Filters -->
                <c:if test="${not empty categorias}">
                    <div style="margin-top: 20px;">
                        <h4>Filtrar por categoría:</h4>
                        <div style="margin-top: 10px;">
                            <a href="${pageContext.request.contextPath}/productos?action=buscar" 
                               class="btn btn-secondary btn-sm">Todas</a>
                            <c:forEach var="cat" items="${categorias}">
                                <a href="${pageContext.request.contextPath}/productos?action=buscar&tipoBusqueda=categoria&termino=${cat}" 
                                   class="btn btn-secondary btn-sm"
                                   style="${cat == terminoBusqueda && tipoBusqueda == 'categoria' ? 'background-color: #3498db; color: white;' : ''}">${cat}</a>
                            </c:forEach>
                        </div>
                    </div>
                </c:if>
            </div>
        </div>

        <!-- Search Results -->
        <c:if test="${not empty productos or not empty terminoBusqueda}">
            <div class="card">
                <div class="card-header">
                    <h2>Resultados de la Búsqueda</h2>
                    <c:if test="${not empty terminoBusqueda}">
                        <p style="margin-top: 10px; color: #666;">
                            Búsqueda: "<strong>${terminoBusqueda}</strong>" por <strong>${tipoBusqueda}</strong>
                        </p>
                    </c:if>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${empty productos}">
                            <div class="empty-state">
                                <h3>No se encontraron productos</h3>
                                <c:choose>
                                    <c:when test="${not empty terminoBusqueda}">
                                        <p>No hay productos que coincidan con su búsqueda: "${terminoBusqueda}"</p>
                                        <a href="${pageContext.request.contextPath}/productos?action=buscar" class="btn btn-secondary">
                                            Nueva Búsqueda
                                        </a>
                                    </c:when>
                                    <c:otherwise>
                                        <p>No hay productos registrados en el inventario</p>
                                        <a href="${pageContext.request.contextPath}/productos?action=nuevo" class="btn btn-primary">
                                            Agregar Primer Producto
                                        </a>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <!-- Results Summary -->
                            <div style="background: #f8f9fa; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
                                <strong>Resultados:</strong> ${totalProductos} producto(s) encontrado(s)
                            </div>
                            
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
                            
                            <!-- Search Actions -->
                            <div style="margin-top: 20px; text-align: center;">
                                <a href="${pageContext.request.contextPath}/productos?action=buscar" class="btn btn-secondary">
                                    🔄 Nueva Búsqueda
                                </a>
                                <a href="${pageContext.request.contextPath}/productos?action=listar" class="btn btn-primary">
                                    📋 Ver Todos los Productos
                                </a>
                                <a href="${pageContext.request.contextPath}/productos?action=nuevo" class="btn btn-success">
                                    ➕ Agregar Producto
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:if>
    </div>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 Brayan-chan Sistema de Inventario - Tiendita.</p>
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

        // Focus en el campo de búsqueda si no hay resultados
        <c:if test="${empty productos and empty terminoBusqueda}">
            document.getElementById('termino').focus();
        </c:if>

        // Highlight search terms in results
        <c:if test="${not empty terminoBusqueda and tipoBusqueda == 'nombre'}">
            var searchTerm = "${terminoBusqueda}";
            if (searchTerm) {
                var cells = document.querySelectorAll('td strong');
                cells.forEach(function(cell) {
                    var content = cell.innerHTML;
                    var regex = new RegExp('(' + searchTerm + ')', 'gi');
                    var highlighted = content.replace(regex, '<mark style="background: #ffeb3b; padding: 2px;">$1</mark>');
                    cell.innerHTML = highlighted;
                });
            }
        </c:if>

        // Form submission with loading state
        document.getElementById('busquedaForm').addEventListener('submit', function() {
            var button = this.querySelector('button[type="submit"]');
            button.innerHTML = '<span class="spinner"></span> Buscando...';
            button.disabled = true;
        });

        // Change placeholder text based on search type
        document.getElementById('tipoBusqueda').addEventListener('change', function() {
            var termino = document.getElementById('termino');
            if (this.value === 'nombre') {
                termino.placeholder = 'Ingrese nombre del producto o deje vacío para mostrar todos';
            } else {
                termino.placeholder = 'Ingrese categoría exacta o deje vacío para mostrar todos';
            }
        });

        // Enter key support
        document.getElementById('termino').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                document.getElementById('busquedaForm').submit();
            }
        });
    </script>
</body>
</html>