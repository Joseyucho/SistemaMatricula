<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Módulo de Reportes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { display: flex; min-height: 100vh; margin: 0; }
        .sidebar { width: 250px; background: #004080; color: white; display: flex; flex-direction: column; }
        .sidebar a { color: white; text-decoration: none; padding: 15px 20px; display: block; border-bottom: 1px solid #003366; }
        .sidebar a:hover { background: #003366; }
        .sidebar .brand { padding: 20px; font-size: 1.2rem; font-weight: bold; text-align: center; background: #003366; }
        .main-content { flex: 1; padding: 20px; background: #f8f9fa; }
    </style>
</head>
<body>

    <jsp:include page="/vistas/menu.jsp" />

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3>📊 Módulo de Reportes</h3>
            <div>
                <span class="badge bg-primary p-2 me-2">${sessionScope.usuario.nombres} (${sessionScope.usuario.rol})</span>
                <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn btn-danger btn-sm">Salir</a>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <div class="row g-4">
            <!-- Reporte de Matrícula -->
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body text-center">
                        <div style="font-size: 3rem;">📋</div>
                        <h5 class="card-title mt-3">Reporte de Matrícula</h5>
                        <p class="text-muted small">Filtrado por Nivel, Grado y Sección.</p>
                        <form action="${pageContext.request.contextPath}/ReporteServlet" method="GET" target="_blank">
                            <input type="hidden" name="tipo" value="matricula">
                            <div class="mb-2">
                                <select name="nivel" class="form-select form-select-sm mb-1">
                                    <option value="">Todos los Niveles</option>
                                    <option value="PRIMARIA">Primaria</option>
                                    <option value="SECUNDARIA">Secundaria</option>
                                </select>
                                <select name="grado" class="form-select form-select-sm mb-1">
                                    <option value="0">Todos los Grados</option>
                                    <c:forEach var="i" begin="1" end="6">
                                        <option value="${i}">${i}°</option>
                                    </c:forEach>
                                </select>
                                <select name="seccion" class="form-select form-select-sm mb-2">
                                    <option value="">Todas las Secciones</option>
                                    <option value="A">A</option>
                                    <option value="B">B</option>
                                    <option value="C">C</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-primary w-100">📄 Generar PDF</button>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Reporte de Pagos -->
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body">
                        <div class="text-center">
                            <div style="font-size: 3rem;">💰</div>
                            <h5 class="card-title mt-3">Reporte de Pagos</h5>
                            <p class="text-muted small">Estado de cuenta de los ingresos de tesorería.</p>
                        </div>
                        <form action="${pageContext.request.contextPath}/ReporteServlet" method="GET" target="_blank">
                            <input type="hidden" name="tipo" value="pagos">
                            <div class="input-group mb-2">
                                <input type="text" name="filtro" class="form-control" placeholder="DNI o Apellidos...">
                                <button type="submit" class="btn btn-warning text-white">Generar</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <!-- Listado de Alumnos -->
            <div class="col-md-4">
                <div class="card shadow-sm h-100">
                    <div class="card-body text-center">
                        <div style="font-size: 3rem;">👥</div>
                        <h5 class="card-title mt-3">Listado de Alumnos</h5>
                        <p class="text-muted small">Filtrado por Nivel, Grado y Sección.</p>
                        <form action="${pageContext.request.contextPath}/ReporteServlet" method="GET" target="_blank">
                            <input type="hidden" name="tipo" value="alumnos">
                            <div class="mb-2">
                                <select name="nivel" class="form-select form-select-sm mb-1">
                                    <option value="">Todos los Niveles</option>
                                    <option value="PRIMARIA">Primaria</option>
                                    <option value="SECUNDARIA">Secundaria</option>
                                </select>
                                <select name="grado" class="form-select form-select-sm mb-1">
                                    <option value="0">Todos los Grados</option>
                                    <c:forEach var="i" begin="1" end="6">
                                        <option value="${i}">${i}°</option>
                                    </c:forEach>
                                </select>
                                <select name="seccion" class="form-select form-select-sm mb-2">
                                    <option value="">Todas las Secciones</option>
                                    <option value="A">A</option>
                                    <option value="B">B</option>
                                    <option value="C">C</option>
                                </select>
                            </div>
                            <button type="submit" class="btn btn-success w-100">📄 Generar PDF</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>