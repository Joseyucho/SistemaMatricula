<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.escuela.modelo.Usuario" %>
<%
    Usuario u = (Usuario) session.getAttribute("usuario");
    if (u == null || !"TESORERIA".equals(u.getRol())) {
        response.sendRedirect(request.getContextPath() + "/vistas/login.jsp"); return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel Tesorería</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { display: flex; min-height: 100vh; margin: 0; background-color: #f8f9fa; }
        .sidebar { width: 250px; background: #004080; color: white; display: flex; flex-direction: column; }
        .sidebar a { color: white; text-decoration: none; padding: 15px 20px; display: block; border-bottom: 1px solid #003366; }
        .sidebar a:hover { background: #003366; }
        .sidebar .brand { padding: 20px; font-size: 1.2rem; font-weight: bold; text-align: center; background: #003366; }
        .main-content { flex: 1; padding: 20px; }
        .card-dashboard { border-radius: 15px; transition: transform 0.2s; }
        .card-dashboard:hover { transform: translateY(-5px); }
    </style>
</head>
<body>

    <jsp:include page="/vistas/menu.jsp" />

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3>💰 Panel de Tesorería</h3>
            <div>
                <span class="badge bg-primary p-2 me-2">👤 <%= u.getNombreCompleto() %> (TESORERIA)</span>
                <a href="<%= request.getContextPath() %>/LogoutServlet" class="btn btn-danger btn-sm">Salir</a>
            </div>
        </div>

        <div class="row g-4 mt-3">
            <!-- Tarjeta de Pagos -->
            <div class="col-md-6">
                <div class="card card-dashboard p-4 text-center shadow-sm">
                    <h1 style="font-size: 3rem;">💵</h1>
                    <h5 class="mt-2">Gestión de Pagos</h5>
                    <p class="text-muted">Registre los pagos de pensiones de los alumnos y genere comprobantes.</p>
                    <a href="<%= request.getContextPath() %>/PagoServlet" class="btn btn-warning w-100 text-white font-weight-bold">
                        Ir a Pagos
                    </a>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>