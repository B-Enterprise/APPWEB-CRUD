<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Test de Conexión</title>
</head>
<body>
    <h1> SERVIDOR FUNCIONANDO CORRECTAMENTE</h1>
    <p>Fecha y hora: <%= new java.util.Date() %></p>
    <p>Contexto: <%= request.getContextPath() %></p>
    <p>Servidor: <%= application.getServerInfo() %></p>
    
    <h3>Enlaces de prueba:</h3>
    <ul>
        <li><a href="/productos">Lista de Productos (Servlet)</a></li>
        <li><a href="/index.jsp">Página Principal</a></li>
    </ul>
</body>
</html>
