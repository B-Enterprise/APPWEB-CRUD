<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agregar Producto - Inventario Tiendita</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="container">
            <h1>Agregar Nuevo Producto</h1>
            <p>Complete el formulario para agregar un producto al inventario</p>
        </div>
    </header>

    <!-- Navigation -->
    <nav class="nav">
        <div class="container">
            <ul>
                <li><a href="${pageContext.request.contextPath}/productos?action=listar">Lista de Productos</a></li>
                <li><a href="${pageContext.request.contextPath}/productos?action=nuevo" class="active">Agregar Producto</a></li>
                <li><a href="${pageContext.request.contextPath}/productos?action=buscar">Buscar Productos</a></li>
            </ul>
        </div>
    </nav>

    <div class="container">
        <!-- Messages -->
        <c:if test="${not empty error}">
            <div class="alert alert-error">${error}</div>
        </c:if>

        <!-- Form Card -->
        <div class="card">
            <div class="card-header">
                <h2>Información del Producto</h2>
            </div>
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/productos" method="post" id="productoForm">
                    <input type="hidden" name="action" value="crear">
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="nombre">Nombre del Producto *</label>
                            <input type="text" 
                                   id="nombre" 
                                   name="nombre" 
                                   class="form-control" 
                                   required 
                                   maxlength="100"
                                   placeholder="Ej: Coca Cola 500ml"
                                   value="${param.nombre}">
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
                                   placeholder="0.00"
                                   value="${param.precio}">
                        </div>
                    </div>
                    
                    <div class="form-group">
                        <label for="descripcion">Descripción</label>
                        <textarea id="descripcion" 
                                  name="descripcion" 
                                  class="form-control" 
                                  rows="3"
                                  placeholder="Descripción detallada del producto (opcional)">${param.descripcion}</textarea>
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
                                   placeholder="0"
                                   value="${param.stock}">
                        </div>
                        
                        <div class="form-group">
                            <label for="categoria">Categoría *</label>
                            <select id="categoria" name="categoria" class="form-control" required>
                                <option value="">Seleccione una categoría</option>
                                <c:forEach var="cat" items="${categorias}">
                                    <option value="${cat}" ${param.categoria == cat ? 'selected' : ''}>${cat}</option>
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
                            💾 Guardar Producto
                        </button>
                        <a href="${pageContext.request.contextPath}/productos?action=listar" class="btn btn-secondary">
                            ↩️ Cancelar
                        </a>
                    </div>
                </form>
            </div>
        </div>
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
        document.getElementById('productoForm').addEventListener('submit', function(e) {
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

            return true;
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

        // Focus en el primer campo
        document.getElementById('nombre').focus();
    </script>
</body>
</html>