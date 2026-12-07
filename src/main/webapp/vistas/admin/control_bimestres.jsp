<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Control de Bimestres</title>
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
            <h3>⚙️ Control de Apertura de Bimestres</h3>
            <div>
                <span class="badge bg-primary p-2 me-2">${sessionScope.usuario.nombres} (${sessionScope.usuario.rol})</span>
                <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn btn-danger btn-sm">Salir</a>
            </div>
        </div>

        <div class="alert alert-info shadow-sm">
            <strong>ℹ️ Información:</strong> Al habilitar un bimestre, los docentes tendrán <strong>7 días calendario</strong> para ingresar o modificar notas. Pasado ese tiempo, el sistema lo cerrará automáticamente.
        </div>

        <c:if test="${not empty sessionScope.msg}">
            <div class="alert alert-success">${sessionScope.msg}</div>
            <c:remove var="msg" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.error}">
            <div class="alert alert-danger">${sessionScope.error}</div>
            <c:remove var="error" scope="session"/>
        </c:if>

        <div class="row g-4">
            <c:forEach var="i" begin="1" end="4">
                <div class="col-md-3">
                    <div class="card shadow-sm text-center h-100">
                        <div class="card-body d-flex flex-column justify-content-between">
                            <div>
                                <h2 class="mb-3">Bimestre ${i}</h2>
                                <c:choose>
                                    <c:when test="${bimestresHabilitados[i]}">
                                        <span class="badge bg-success p-2 mb-3 w-100">🔓 HABILITADO</span>
                                        <p class="text-muted small">Los docentes pueden ingresar notas.</p>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-danger p-2 mb-3 w-100">🔒 CERRADO</span>
                                        <p class="text-muted small">No se permite el ingreso de notas.</p>
                                    </c:otherwise>
                                </c:choose>
                            </div>

                            <form action="${pageContext.request.contextPath}/BimestreServlet" method="POST">
                                <input type="hidden" name="bimestre" value="${i}">
                                <c:choose>
                                    <c:when test="${bimestresHabilitados[i]}">
                                        <input type="hidden" name="accion" value="cerrar">
                                        <button type="submit" class="btn btn-danger w-100" onclick="return confirm('¿Cerrar el Bimestre ${i}? Los docentes ya no podrán ingresar notas.');">
                                            🔒 Cerrar Bimestre
                                        </button>
                                    </c:when>
                                    <c:otherwise>
                                        <input type="hidden" name="accion" value="habilitar">
                                        <button type="submit" class="btn btn-success w-100" onclick="return confirm('¿Habilitar el Bimestre ${i} por 7 días?');">
                                            🔓 Habilitar (7 días)
                                        </button>
                                    </c:otherwise>
                                </c:choose>
                            </form>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>