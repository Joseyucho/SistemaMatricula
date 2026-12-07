<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.escuela.modelo.Usuario" %>
<%
    Usuario u = (Usuario) session.getAttribute("usuario");
    if (u == null || !"DOCENTE".equals(u.getRol())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp"); return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel Docente</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { background: #f8f9fa; }
        .card-dashboard { border-radius: 15px; transition: transform 0.2s; }
        .card-dashboard:hover { transform: translateY(-5px); }
    </style>
</head>
<body>

    <!-- Barra de navegación -->
    <nav class="navbar navbar-dark bg-primary px-3">
        <span class="navbar-brand">👨‍🏫 Panel Docente</span>
        <div class="text-white">
            <span class="badge bg-warning text-dark me-3">👤 <%= u.getNombres() + " " + u.getApellidos() %></span>
            <a href="<%= request.getContextPath() %>/LogoutServlet" class="btn btn-outline-light btn-sm">Salir</a>
        </div>
    </nav>

    <!-- Contenido Principal -->
    <div class="container mt-5">
        <h3 class="mb-4">Bienvenido, Docente</h3>
        <div class="row g-4">
            <!-- Tarjeta de Notas -->
            <div class="col-md-6">
                <div class="card card-dashboard p-4 text-center shadow-sm">
                    <i class="bi bi-pencil-square" style="font-size:2.5rem;color:#1e3a8a;"></i>
                    <h5 class="mt-2">Registro de Notas</h5>
                    <a href="<%= request.getContextPath() %>/NotaServlet" class="btn btn-primary w-100">Ir a Notas</a>
                </div>
            </div>
            <!-- Tarjeta de Asistencia -->
            <div class="col-md-6">
                <div class="card card-dashboard p-4 text-center shadow-sm">
                    <i class="bi bi-calendar-check" style="font-size:2.5rem;color:#10b981;"></i>
                    <h5 class="mt-2">Registro de Asistencia</h5>
                    <a href="<%= request.getContextPath() %>/AsistenciaServlet" class="btn btn-success w-100">Ir</a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>