<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Login - Sistema Matrícula</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #004080 0%, #003366 100%);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
        }
        .card-login {
            width: 400px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            border: none;
        }
        .card-header-custom {
            background: #0056b3;
            color: white;
            border-radius: 15px 15px 0 0 !important;
            text-align: center;
            padding: 30px;
        }
    </style>
</head>
<body>

    <div class="card card-login">
        <div class="card-header-custom">
            <img src="${pageContext.request.contextPath}/img/logo_ritela.png" alt="Logo Institución" style="max-height: 80px; margin-bottom: 10px;">
            <h3 class="fw-bold">Sistema de Matrícula</h3>
            <p class="mb-0">Colegio Primaria y Secundaria</p>
        </div>

        <div class="card-body p-4">
            <%-- 🚨 MOSTRAR EL MENSAJE DE ERROR SI EXISTE --%>
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-danger text-center fw-bold">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/LoginServlet" method="POST">
                <div class="mb-3">
                    <label class="form-label fw-bold">Usuario</label>
                    <input type="text" name="usuario" class="form-control form-control-lg" placeholder="Ingrese su usuario" required>
                </div>
                <div class="mb-4">
                    <label class="form-label fw-bold">Contraseña</label>
                    <input type="password" name="clave" class="form-control form-control-lg" placeholder="Ingrese su contraseña" required>
                </div>
                <button type="submit" class="btn btn-primary w-100 btn-lg">➜ Ingresar</button>
            </form>
            
            <hr class="mt-4">
            <p class="text-muted text-center small mb-0">
                <strong>Usuarios de prueba (clave: admin123):</strong><br>
                admin · secretaria · docente · director · tesoreria
            </p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>