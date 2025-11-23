<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Inventario Tiendita</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <style>
        .error-container {
            text-align: center;
            padding: 50px 20px;
        }
        .error-icon {
            font-size: 100px;
            color: #e74c3c;
            margin-bottom: 20px;
        }
        .error-title {
            font-size: 2.5em;
            color: #e74c3c;
            margin-bottom: 20px;
        }
        .error-message {
            font-size: 1.2em;
            color: #666;
            margin-bottom: 30px;
        }
        .error-details {
            background: #f8f9fa;
            border: 1px solid #dee2e6;
            border-radius: 5px;
            padding: 20px;
            margin: 20px auto;
            max-width: 800px;
            text-align: left;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="container">
            <h1> Error</h1>
            <p>Ha ocurrido un error en la aplicación</p>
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

    <!-- Main Content -->
    <main class="container">
        <div class="error-container">
            <div class="error-icon"></div>
            <h2 class="error-title">¡Algo salió mal!</h2>
            
            <% if (request.getAttribute("error") != null) { %>
                <p class="error-message"><%= request.getAttribute("error") %></p>
            <% } else { %>
                <p class="error-message">Lo sentimos, ha ocurrido un error inesperado.</p>
            <% } %>

            <div style="margin-top: 30px;">
                <a href="${pageContext.request.contextPath}/productos?action=listar" class="btn btn-primary">
                     Volver al Inicio
                </a>
                <a href="${pageContext.request.contextPath}/productos?action=nuevo" class="btn btn-success">
                     Agregar Producto
                </a>
            </div>

            <% if (exception != null) { %>
                <div class="error-details">
                    <h3>Detalles técnicos:</h3>
                    <p><strong>Tipo:</strong> <%= exception.getClass().getName() %></p>
                    <p><strong>Mensaje:</strong> <%= exception.getMessage() %></p>
                </div>
            <% } %>
        </div>
    </main>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 Brayan-chan Sistema de Inventario - Tiendita.</p>
        </div>
    </footer>
</body>
</html>