<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Editar Producto - Inventario Tiendita</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="container">
            <h1>Editar Producto</h1>
            <p>Modifique la información del producto</p>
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
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <c:if test="${not empty producto}">
            <!-- Current Product Info -->
            <div class="card">
                <div class="card-header">
                    <h2>Editando: ${producto.nombre}</h2>
                </div>
                <div class="card-body">
                    <div style="background: #f8f9fa; padding: 15px; border-radius: 5px; margin-bottom: 20px;">
                        <strong>ID:</strong> ${producto.id} | 
                        <strong>Creado:</strong> <fmt:formatDate value="${producto.fechaCreacion}" pattern="dd/MM/yyyy HH:mm"/> | 
                        <strong>Última actualización:</strong> <fmt:formatDate value="${producto.fechaActualizacion}" pattern="dd/MM/yyyy HH:mm"/>
                    </div>
                    
                    <form action="${pageContext.request.contextPath}/productos" method="post" id="editarProductoForm">
                        <input type="hidden" name="action" value="actualizar">
                        <input type="hidden" name="id" value="${producto.id}">
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label for="nombre">Nombre del Producto *</label>
                                <input type="text" 
                                       id="nombre" 
                                       name="nombre" 
                                       class="form-control" 
                                       required 
                                       maxlength="100"
                                       value="${producto.nombre}">
                            </div>
                            
                            <div class="form-group">
                                <label for="precio">Precio *</label>
                                <input type="number" 
                                       id="precio" 
                                       name="precio" 
                                       class="form-control" 
                                       required 
                                       min="0" 
                                       step="0.01"
                                       value="${producto.precio}">
                            </div>
                        </div>
                        
                        <div class="form-group">
                            <label for="descripcion">Descripción</label>
                            <textarea id="descripcion" 
                                      name="descripcion" 
                                      class="form-control" 
                                      rows="3"
                                      placeholder="Descripción detallada del producto">${producto.descripcion}</textarea>
                        </div>
                        
                        <div class="form-row">
                            <div class="form-group">
                                <label for="stock">Cantidad en Stock *</label>
                                <input type="number" 
                                       id="stock" 
                                       name="stock" 
                                       class="form-control" 
                                       required 
                                       min="0"
                                       value="${producto.stock}">
                                <small style="color: #666;">Stock actual: ${producto.stock} unidades</small>
                            </div>
                            
                            <div class="form-group">
                                <label for="categoria">Categoría *</label>
                                <select id="categoria" name="categoria" class="form-control" required>
                                    <c:forEach var="cat" items="${categorias}">
                                        <option value="${cat}" ${producto.categoria == cat ? 'selected' : ''}>${cat}</option>
                                    </c:forEach>
                                    <option value="nueva">+ Nueva Categoría</option>
                                </select>
                            </div>
                        </div>
                        
                        <!-- Campo para nueva categoría (inicialmente oculto) -->
                        <div class="form-group" id="nuevaCategoriaGroup" style="display: none;">
                            <label for="nuevaCategoria">Nueva Categoría</label>
                            <input type="text" 
                                   id="nuevaCategoria" 
                                   name="nuevaCategoria" 
                                   class="form-control" 
                                   maxlength="50"
                                   placeholder="Nombre de la nueva categoría">
                        </div>
                        
                        <div class="form-actions">
                            <button type="submit" class="btn btn-success">
                                💾 Actualizar Producto
                            </button>
                            <a href="${pageContext.request.contextPath}/productos?action=ver&id=${producto.id}" class="btn btn-primary">
                                👁️ Ver Detalles
                            </a>
                            <a href="${pageContext.request.contextPath}/productos?action=listar" class="btn btn-secondary">
                                ↩️ Volver a la Lista
                            </a>
                        </div>
                    </form>
                </div>
            </div>
            
            <!-- Danger Zone -->
            <div class="card" style="border-left: 4px solid #e74c3c;">
                <div class="card-header" style="background-color: #ffebee;">
                    <h2 style="color: #c62828;">⚠️ Zona de Peligro</h2>
                </div>
                <div class="card-body">
                    <p style="color: #666; margin-bottom: 15px;">
                        Esta acción eliminará permanentemente el producto del inventario. Esta acción no se puede deshacer.
                    </p>
                    <a href="${pageContext.request.contextPath}/productos?action=eliminar&id=${producto.id}" 
                       class="btn btn-danger"
                       onclick="return confirm('¿Está absolutamente seguro que desea eliminar este producto?\n\nProducto: ${producto.nombre}\nEsta acción no se puede deshacer.')">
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
                        <p>El producto que intenta editar no existe o ha sido eliminado</p>
                        <a href="${pageContext.request.contextPath}/productos?action=listar" class="btn btn-primary">
                            Volver a la Lista
                        </a>
                    </div>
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
        // Mostrar/ocultar campo de nueva categoría
        document.getElementById('categoria').addEventListener('change', function() {
            var nuevaCategoriaGroup = document.getElementById('nuevaCategoriaGroup');
            var nuevaCategoriaInput = document.getElementById('nuevaCategoria');
            
            if (this.value === 'nueva') {
                nuevaCategoriaGroup.style.display = 'block';
                nuevaCategoriaInput.required = true;
                nuevaCategoriaInput.focus();
            } else {
                nuevaCategoriaGroup.style.display = 'none';
                nuevaCategoriaInput.required = false;
                nuevaCategoriaInput.value = '';
            }
        });

        // Validación del formulario
        document.getElementById('editarProductoForm').addEventListener('submit', function(e) {
            var nombre = document.getElementById('nombre').value.trim();
            var precio = parseFloat(document.getElementById('precio').value);
            var stock = parseInt(document.getElementById('stock').value);
            var categoria = document.getElementById('categoria').value;
            var nuevaCategoria = document.getElementById('nuevaCategoria').value.trim();

            if (!nombre) {
                alert('El nombre del producto es obligatorio');
                e.preventDefault();
                return false;
            }

            if (isNaN(precio) || precio <= 0) {
                alert('El precio debe ser un número mayor que cero');
                e.preventDefault();
                return false;
            }

            if (isNaN(stock) || stock < 0) {
                alert('El stock debe ser un número mayor o igual que cero');
                e.preventDefault();
                return false;
            }

            if (!categoria) {
                alert('Debe seleccionar una categoría');
                e.preventDefault();
                return false;
            }

            if (categoria === 'nueva' && !nuevaCategoria) {
                alert('Debe ingresar el nombre de la nueva categoría');
                e.preventDefault();
                return false;
            }

            // Confirmación antes de actualizar
            return confirm('¿Está seguro que desea actualizar este producto?');
        });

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

        // Highlight changes
        var originalValues = {
            nombre: '${producto.nombre}',
            precio: '${producto.precio}',
            descripcion: '${producto.descripcion}',
            stock: '${producto.stock}',
            categoria: '${producto.categoria}'
        };

        function highlightChanges() {
            var fields = ['nombre', 'precio', 'descripcion', 'stock', 'categoria'];
            fields.forEach(function(field) {
                var element = document.getElementById(field);
                if (element.value !== originalValues[field]) {
                    element.style.borderColor = '#f39c12';
                    element.style.backgroundColor = '#fff9e5';
                } else {
                    element.style.borderColor = '#e9ecef';
                    element.style.backgroundColor = 'white';
                }
            });
        }

        // Add change listeners
        ['nombre', 'precio', 'descripcion', 'stock', 'categoria'].forEach(function(field) {
            document.getElementById(field).addEventListener('input', highlightChanges);
        });
    </script>
</body>
</html>