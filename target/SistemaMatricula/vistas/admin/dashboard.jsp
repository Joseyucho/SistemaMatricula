<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="com.escuela.modelo.Usuario" %>
<%
    Usuario u = (Usuario) session.getAttribute("usuario");
    if (u == null || !"ADMIN".equals(u.getRol())) {
        response.sendRedirect(request.getContextPath() + "/vistas/login.jsp"); return;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Panel Administrador</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #f0f2f5;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        
        /* Barra superior estética */
        .top-navbar {
            background: linear-gradient(135deg, #004080 0%, #003366 100%);
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            padding: 15px 30px;
        }

        /* Contenedor principal */
        .main-container {
            flex: 1;
            padding: 40px 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* Tarjetas de acceso rápido */
        .card-dashboard {
            border: none;
            border-radius: 20px;
            transition: all 0.3s ease;
            box-shadow: 0 10px 20px rgba(0,0,0,0.05);
            background: white;
            height: 100%;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 30px 20px;
            text-decoration: none;
            color: #333;
            position: relative;
            overflow: hidden;
        }

        /* Efecto al pasar el mouse */
        .card-dashboard:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.15);
            color: #004080;
        }

        /* Línea decorativa superior en cada tarjeta */
        .card-dashboard::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: #004080;
            transition: height 0.3s ease;
        }
        .card-dashboard:hover::before {
            height: 8px;
        }

        /* Colores específicos para cada tarjeta */
        .card-alumnos::before { background: #3b82f6; }
        .card-docentes::before { background: #8b5cf6; }
        .card-cursos::before { background: #f59e0b; }
        .card-notas::before { background: #10b981; }
        .card-tesoreria::before { background: #f97316; }
        .card-reportes::before { background: #ef4444; }
        .card-auditoria::before { background: #64748b; }
        .card-bimestres::before { background: #0f766e; }
        .card-usuarios::before { background: #0284c7; }

        /* Iconos grandes */
        .icon-box {
            font-size: 3.5rem;
            margin-bottom: 15px;
            transition: transform 0.3s ease;
        }
        .card-dashboard:hover .icon-box {
            transform: scale(1.15);
        }

        /* Texto de la tarjeta */
        .card-title {
            font-size: 1.2rem;
            font-weight: 600;
            margin-bottom: 0;
        }
    </style>
</head>
<body>

    <!-- 🧭 BARRA SUPERIOR (Sin menú lateral) -->
    <nav class="top-navbar d-flex justify-content-between align-items-center">
        <div class="text-white fs-4 fw-bold">
             <!--🎓 --->
             Panel Administrador
        </div>
        <div class="d-flex align-items-center">
            <span class="badge bg-light text-dark me-3 p-2 fs-6 shadow-sm">
                👤 <%= u.getNombreCompleto() %>
            </span>
            <a href="<%= request.getContextPath() %>/LogoutServlet" class="btn btn-outline-light btn-sm">
                Salir
            </a>
        </div>
    </nav>

    <!-- 📊 CONTENIDO PRINCIPAL (Solo iconos de acceso rápido) -->
    <div class="main-container">
        
        <div class="text-center mb-5">
            <h2 class="fw-bold text-secondary">Bienvenido al Sistema de Matrícula</h2>
            <p class="text-muted">Selecciona un módulo para comenzar a trabajar</p>
        </div>

        <!-- Cuadrícula de Tarjetas -->
        <div class="row g-4 justify-content-center" style="max-width: 1200px; width: 100%;">
            
            <!-- Alumnos -->
            <div class="col-6 col-md-4 col-lg-3">
                <a href="<%= request.getContextPath() %>/AlumnoServlet" class="card card-dashboard card-alumnos">
                    <div class="icon-box">👥</div>
                    <div class="card-title">Alumnos</div>
                </a>
            </div>
            
            <!-- Docentes -->
            <div class="col-6 col-md-4 col-lg-3">
                <a href="<%= request.getContextPath() %>/DocenteServlet" class="card card-dashboard card-docentes">
                    <div class="icon-box">👨‍🏫</div>
                    <div class="card-title">Docentes</div>
                </a>
            </div>
            
            <!-- Cursos -->
            <div class="col-6 col-md-4 col-lg-3">
                <a href="<%= request.getContextPath() %>/CursoServlet" class="card card-dashboard card-cursos">
                    <div class="icon-box">📚</div>
                    <div class="card-title">Cursos</div>
                </a>
            </div>
            
            <!-- Usuarios -->
            <div class="col-6 col-md-4 col-lg-3">
                <a href="<%= request.getContextPath() %>/UsuarioServlet" class="card card-dashboard card-usuarios">
                    <div class="icon-box">👤</div>
                    <div class="card-title">Usuarios</div>
                </a>
            </div>
                    
           <!-- Tesorería -->
            <div class="col-6 col-md-4 col-lg-3">
                <a href="<%= request.getContextPath() %>/PagoServlet" class="card card-dashboard card-tesoreria">
                    <div class="icon-box">💰</div>
                    <div class="card-title">Tesorería</div>
                </a>
            </div>
            <!-- Notas -->
            <div class="col-6 col-md-4 col-lg-3">
                <a href="<%= request.getContextPath() %>/NotaServlet" class="card card-dashboard card-notas">
                    <div class="icon-box">📝</div>
                    <div class="card-title">Notas</div>
                </a>
            </div>
            
            <!-- Reportes -->
            <div class="col-6 col-md-4 col-lg-3">
                <a href="<%= request.getContextPath() %>/ReporteServlet" class="card card-dashboard card-reportes">
                    <div class="icon-box">📊</div>
                    <div class="card-title">Reportes</div>
                </a>
            </div>
            
            <!-- Auditoría -->
            <div class="col-6 col-md-4 col-lg-3">
                <a href="<%= request.getContextPath() %>/AuditoriaServlet" class="card card-dashboard card-auditoria">
                    <div class="icon-box">🔍</div>
                    <div class="card-title">Auditoría</div>
                </a>
            </div>
            
            <!-- Control Bimestres -->
            <div class="col-6 col-md-4 col-lg-3">
                <a href="<%= request.getContextPath() %>/BimestreServlet" class="card card-dashboard card-bimestres">
                    <div class="icon-box">⚙️</div>
                    <div class="card-title">Bimestres</div>
                </a>
            </div>

            

        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>