<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Auditoría del Sistema</title>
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
            <h3>🔍 Auditoría del Sistema</h3>
            <div>
                <span class="badge bg-primary p-2 me-2">${sessionScope.usuario.nombreCompleto} (${sessionScope.usuario.rol})</span>
                <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn btn-danger btn-sm">Salir</a>
            </div>
        </div>

        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>

        <ul class="nav nav-tabs mb-4">
            <li class="nav-item"><button class="nav-link active" data-bs-toggle="tab" data-bs-target="#tabNotas">📝 Notas</button></li>
            <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabAlumnos">👥 Alumnos</button></li>
            <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabSesiones">🔑 Sesiones</button></li>
            <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabPagos">💵 Pagos Realizados</button></li>
            <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabAnulados">🚫 Pagos Anulados</button></li>
        </ul>

        <div class="tab-content">
            <!-- TAB NOTAS -->
            <div class="tab-pane fade show active" id="tabNotas">
                <c:if test="${empty auditoriaNotas}"><div class="alert alert-info">No hay registros.</div></c:if>
                <c:if test="${not empty auditoriaNotas}">
                    <table class="table table-sm table-bordered bg-white">
                        <thead class="table-dark"><tr><th>Fecha</th><th>Usuario</th><th>Cargo</th><th>Alumno</th><th>Curso</th><th>Bim</th><th>Ant</th><th>Nva</th><th>Motivo</th></tr></thead>
                        <tbody>
                            <c:forEach var="a" items="${auditoriaNotas}">
                                <tr>
                                    <td><fmt:formatDate value="${a[0]}" pattern="dd/MM/yyyy HH:mm"/></td>
                                    <td>${a[1]}</td><td>${a[2]}</td><td>${a[3]}</td><td>${a[4]}</td><td>${a[5]}</td>
                                    <td class="text-danger">${a[6]}</td><td class="text-success">${a[7]}</td><td>${a[8]}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>
            </div>

            <!-- TAB ALUMNOS -->
            <div class="tab-pane fade" id="tabAlumnos">
                <c:if test="${empty auditoriaAlumnos}"><div class="alert alert-info">No hay registros.</div></c:if>
                <c:if test="${not empty auditoriaAlumnos}">
                    <table class="table table-sm table-bordered bg-white">
                        <thead class="table-dark"><tr><th>Fecha</th><th>Usuario</th><th>Cargo</th><th>Alumno</th><th>Motivo</th><th>Antes</th><th>Después</th><th>IP</th></tr></thead>
                        <tbody>
                            <c:forEach var="a" items="${auditoriaAlumnos}">
                                <tr>
                                    <td><fmt:formatDate value="${a[0]}" pattern="dd/MM/yyyy HH:mm"/></td>
                                    <td>${a[1]}</td><td>${a[2]}</td><td>${a[3]}</td><td>${a[4]}</td>
                                    <td><small>${a[5]}</small></td><td><small>${a[6]}</small></td><td><code>${a[7]}</code></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>
            </div>

            <!-- TAB SESIONES -->
            <div class="tab-pane fade" id="tabSesiones">
                <c:if test="${empty auditoriaSesiones}"><div class="alert alert-info">No hay registros.</div></c:if>
                <c:if test="${not empty auditoriaSesiones}">
                    <table class="table table-sm table-bordered bg-white">
                        <thead class="table-dark"><tr><th>Ingreso</th><th>Salida</th><th>Usuario</th><th>Cargo</th><th>IP</th></tr></thead>
                        <tbody>
                            <c:forEach var="s" items="${auditoriaSesiones}">
                                <tr>
                                    <td><fmt:formatDate value="${s[0]}" pattern="dd/MM/yyyy HH:mm:ss"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${not empty s[1]}"><fmt:formatDate value="${s[1]}" pattern="dd/MM/yyyy HH:mm:ss"/></c:when>
                                            <c:otherwise><span class="badge bg-success">En línea</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${s[2]}</td><td>${s[3]}</td><td><code>${s[4]}</code></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>
            </div>

            <!-- TAB PAGOS REALIZADOS -->
            <div class="tab-pane fade" id="tabPagos">
                <c:if test="${empty auditoriaPagos}"><div class="alert alert-info">No hay pagos registrados.</div></c:if>
                <c:if test="${not empty auditoriaPagos}">
                    <table class="table table-sm table-bordered bg-white">
                        <thead class="table-dark">
                            <tr><th>Fecha Pago</th><th>Alumno</th><th>Concepto</th><th>Mes</th><th>Año</th><th>Monto</th><th>Registrado Por</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach var="p" items="${auditoriaPagos}">
                                <tr>
                                    <td><fmt:formatDate value="${p[0]}" pattern="dd/MM/yyyy HH:mm"/></td>
                                    <td>${p[1]}</td><td>${p[2]}</td>
                                    <td>${p[3]}</td><td>${p[4]}</td>
                                    <td class="text-success fw-bold">S/ ${p[5]}</td>
                                    <td><span class="badge bg-primary">${p[6]}</span></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>
            </div>

            <!-- TAB PAGOS ANULADOS -->
            <div class="tab-pane fade" id="tabAnulados">
                <c:if test="${empty auditoriaAnulados}"><div class="alert alert-info">No hay pagos anulados.</div></c:if>
                <c:if test="${not empty auditoriaAnulados}">
                    <table class="table table-sm table-bordered bg-white">
                        <thead class="table-dark">
                            <tr><th>Alumno</th><th>Concepto</th><th>Mes</th><th>Año</th><th>Monto</th><th>Motivo de Anulación</th></tr>
                        </thead>
                        <tbody>
                            <c:forEach var="a" items="${auditoriaAnulados}">
                                <tr>
                                    <td>${a[0]}</td><td>${a[1]}</td>
                                    <td>${a[2]}</td><td>${a[3]}</td>
                                    <td class="text-danger fw-bold">S/ ${a[4]}</td>
                                    <td><span class="badge bg-danger">${a[5]}</span></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:if>
            </div>
            
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>