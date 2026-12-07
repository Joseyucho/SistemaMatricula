<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registro de Notas</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { display: flex; min-height: 100vh; margin: 0; }
        .sidebar { width: 250px; background: #004080; color: white; display: flex; flex-direction: column; }
        .sidebar a { color: white; text-decoration: none; padding: 15px 20px; display: block; border-bottom: 1px solid #003366; }
        .sidebar a:hover { background: #003366; }
        .sidebar .brand { padding: 20px; font-size: 1.2rem; font-weight: bold; text-align: center; background: #003366; }
        .main-content { flex: 1; padding: 20px; background: #f8f9fa; }
        .tabla-notas th { background-color: #343a40; color: white; }
        .filtros { display: flex; gap: 10px; align-items: flex-end; flex-wrap: wrap; }
        .filtros div { display: flex; flex-direction: column; }
        .filtros label { font-size: 0.85rem; font-weight: bold; margin-bottom: 3px; }
        .fila-bloqueada { background-color: #fdecea; }
        .input-bloqueado { background: #e0e0e0; cursor: not-allowed; }
        .candado { color: red; font-weight: bold; margin-left: 5px; }
        .opciones-deshabilitadas { opacity: 0.5; pointer-events: none; }
    </style>
</head>
<body>

    <jsp:include page="/vistas/menu.jsp" />

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3>📝 Registro de Notas por Bimestre</h3>
            <div>
                <span class="badge bg-primary p-2 me-2">${sessionScope.usuario.nombres} (${sessionScope.usuario.rol})</span>
                <a href="${pageContext.request.contextPath}/LogoutServlet" class="btn btn-danger btn-sm">Salir</a>
            </div>
        </div>

        <c:if test="${not empty sessionScope.msg}">
            <div class="alert alert-success">${sessionScope.msg}</div>
            <c:remove var="msg" scope="session"/>
        </c:if>
        <c:if test="${not empty sessionScope.error}">
            <div class="alert alert-danger">${sessionScope.error}</div>
            <c:remove var="error" scope="session"/>
        </c:if>
        
        <%-- 🚨 MENSAJE SI EL BIMESTRE ESTÁ CERRADO --%>
        <c:if test="${not bimestreAbierto}">
            <div class="alert alert-danger text-center py-4 shadow-sm">
                <h4 class="alert-heading">🔒 Bimestre Cerrado</h4>
                <p class="mb-0">El <strong>Bimestre ${bimestreActual}</strong> aún no ha sido habilitado por el Administrador.</p>
                <hr>
                <p class="mb-0 small">Todas las opciones de búsqueda y registro están deshabilitadas hasta que el Administrador aperture el bimestre.</p>
            </div>
        </c:if>
        
        <%-- 🚨 MENSAJE DE ADVERTENCIA CUANDO QUEDAN POCOS DÍAS --%>
        <c:if test="${bimestreAbierto and diasRestantes <= 2}">
            <div class="alert alert-warning text-center py-3 shadow-sm border-warning">
                <h5 class="alert-heading">⚠️ ¡Atención! El plazo está por vencer</h5>
                <p class="mb-0">Quedan solo <strong>${diasRestantes} días</strong> para el cierre del Bimestre ${bimestreActual}. Por favor, termine de registrar sus notas.</p>
            </div>
        </c:if>

        <%-- 🚨 MENSAJE INFORMATIVO DE DÍAS RESTANTES --%>
        <c:if test="${bimestreAbierto and diasRestantes > 2}">
            <div class="alert alert-success text-center py-3 shadow-sm border-success">
                <h5 class="alert-heading">🔓 Bimestre Abierto</h5>
                <p class="mb-0">Tienes <strong>${diasRestantes} días</strong> para el llenado de notas del Bimestre ${bimestreActual}.</p>
            </div>
        </c:if>
        
        <c:if test="${not empty advertencia}">
            <div class="alert alert-warning">
                <strong>⚠️ Aviso:</strong> ${advertencia}
            </div>
            <c:remove var="advertencia" scope="request"/>
        </c:if>

        <%-- 🚨 CONTENEDOR QUE SE DESHABILITA SI EL BIMESTRE ESTÁ CERRADO --%>
        <div class="${not bimestreAbierto ? 'opciones-deshabilitadas' : ''}">
            <div class="card mb-4 shadow-sm">
                <div class="card-body">
                    <form action="${pageContext.request.contextPath}/NotaServlet" method="GET" class="filtros">
                        
                        <c:if test="${sessionScope.usuario.rol != 'DOCENTE'}">
                            <div>
                                <label>Nivel</label>
                                <select name="nivel" class="form-select form-select-sm" ${not bimestreAbierto ? 'disabled' : ''}>
                                    <option value="">Todos</option>
                                    <option value="PRIMARIA" ${param.nivel == 'PRIMARIA' ? 'selected' : ''}>Primaria</option>
                                    <option value="SECUNDARIA" ${param.nivel == 'SECUNDARIA' ? 'selected' : ''}>Secundaria</option>
                                </select>
                            </div>
                            <div>
                                <label>Grado</label>
                                <select name="grado" class="form-select form-select-sm" ${not bimestreAbierto ? 'disabled' : ''}>
                                    <option value="0">Todos</option>
                                    <c:forEach var="i" begin="1" end="6">
                                        <option value="${i}" ${param.grado == i ? 'selected' : ''}>${i}°</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div>
                                <label>Sección</label>
                                <select name="seccion" class="form-select form-select-sm" ${not bimestreAbierto ? 'disabled' : ''}>
                                    <option value="">Todas</option>
                                    <option value="A" ${param.seccion == 'A' ? 'selected' : ''}>A</option>
                                    <option value="B" ${param.seccion == 'B' ? 'selected' : ''}>B</option>
                                    <option value="C" ${param.seccion == 'C' ? 'selected' : ''}>C</option>
                                </select>
                            </div>
                        </c:if>
                        
                        <c:if test="${sessionScope.usuario.rol == 'DOCENTE'}">
                            <div>
                                <label>Nivel</label>
                                <select name="nivel" class="form-select form-select-sm" ${not bimestreAbierto ? 'disabled' : ''}>
                                    <c:forEach var="n" items="${nivelesUnicos}">
                                        <option value="${n}" ${n == nivelDefault ? 'selected' : ''}>${n}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div>
                                <label>Grado</label>
                                <select name="grado" class="form-select form-select-sm" ${not bimestreAbierto ? 'disabled' : ''}>
                                    <c:forEach var="g" items="${gradosUnicos}">
                                        <option value="${g}" ${g == gradoDefault ? 'selected' : ''}>${g}°</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div>
                                <label>Sección</label>
                                <select name="seccion" class="form-select form-select-sm" ${not bimestreAbierto ? 'disabled' : ''}>
                                    <c:forEach var="c" items="${cursos}">
                                        <option value="${c.seccion}" ${c.seccion == seccionDefault ? 'selected' : ''}>${c.seccion}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </c:if>

                        <div>
                            <label>Bimestre</label>
                            <select name="bimestre" class="form-select form-select-sm" ${not bimestreAbierto ? 'disabled' : ''}>
                                <c:set var="bimActual" value="${not empty bimestreActual ? bimestreActual : (not empty param.bimestre ? param.bimestre : 1)}" />
                                <option value="1" ${bimActual == 1 ? 'selected' : ''}>Bimestre 1</option>
                                <option value="2" ${bimActual == 2 ? 'selected' : ''}>Bimestre 2</option>
                                <option value="3" ${bimActual == 3 ? 'selected' : ''}>Bimestre 3</option>
                                <option value="4" ${bimActual == 4 ? 'selected' : ''}>Bimestre 4</option>
                            </select>
                        </div>
                        <div>
                            <button type="submit" class="btn btn-primary btn-sm" ${not bimestreAbierto ? 'disabled' : ''}>🔍 Buscar</button>
                        </div>
                    </form>
                </div>
            </div>

            <c:if test="${not empty alumnos}">
                <h5 class="mb-3">Resultados de la Búsqueda</h5>
                <table class="table table-bordered table-hover shadow-sm bg-white tabla-notas">
                    <thead>
                        <tr>
                            <th>#</th>
                            <th>Apellidos y Nombres</th>
                            <th>DNI</th>
                            <th>Grado/Sección</th>
                            <th style="width: 40%;">Registrar Nota</th>
                            <th>Estado</th>
                            <c:if test="${sessionScope.usuario.rol != 'DOCENTE'}">
                                <th>Libreta</th>
                            </c:if>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="a" items="${alumnos}" varStatus="s">
                            <c:set var="deuda" value="${deudas[a.id]}" />
                            <c:set var="bloqueado" value="${deuda != null && deuda >= 3}" />

                            <tr class="${bloqueado ? 'fila-bloqueada' : ''}">
                                <td>${s.index + 1}</td>
                                <td>${a.apellidos}, ${a.nombres}</td>
                                <td>${a.dni}</td>
                                <td>${a.grado}° - ${a.seccion}</td>
                                
                                <td>
                                    <c:choose>
                                        <c:when test="${not bimestreAbierto}">
                                            <input type="number" class="form-control form-control-sm input-bloqueado" disabled>
                                            <span class="candado">🔒 Bimestre cerrado</span>
                                        </c:when>
                                        <c:when test="${bloqueado}">
                                            <input type="number" class="form-control form-control-sm input-bloqueado" disabled title="Deuda: ${deuda} mensualidades vencidas">
                                            <span class="candado">🔒 Bloqueado por deuda</span>
                                        </c:when>
                                        <c:otherwise>
                                            <form action="${pageContext.request.contextPath}/NotaServlet" method="POST" class="d-flex gap-2">
                                                <input type="hidden" name="alumnoId" value="${a.id}">
                                                <input type="hidden" name="bimestre" value="${not empty bimestreActual ? bimestreActual : 1}">
                                                <input type="hidden" name="nivel" value="${param.nivel}">
                                                <input type="hidden" name="grado" value="${param.grado}">
                                                <input type="hidden" name="seccion" value="${param.seccion}">
                                                <input type="hidden" name="dni" value="${param.dni}">
                                                
                                                <select name="cursoId" class="form-select form-select-sm" required>
                                                    <option value="">Seleccione curso...</option>
                                                    <c:forEach var="c" items="${cursos}">
                                                        <c:if test="${c.grado == a.grado && c.seccion == a.seccion}">
                                                            <option value="${c.id}">${c.nombre}</option>
                                                        </c:if>
                                                    </c:forEach>
                                                </select>
                                                
                                                <input type="number" name="nota" min="0" max="20" step="0.5" required class="form-control form-control-sm" style="width: 80px;" placeholder="0-20">
                                                
                                                <button type="submit" class="btn btn-success btn-sm">Guardar</button>
                                            </form>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                
                                <td>
                                    <c:choose>
                                        <c:when test="${not bimestreAbierto}">
                                            <span class="badge bg-secondary">CERRADO</span>
                                        </c:when>
                                        <c:when test="${bloqueado}">
                                            <span class="badge bg-danger">BLOQUEADO</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-success">Habilitado</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                
                                <c:if test="${sessionScope.usuario.rol != 'DOCENTE'}">
                                    <td>
                                        <a href="${pageContext.request.contextPath}/LibretaServlet?alumnoId=${a.id}&bimestre=${not empty bimestreActual ? bimestreActual : 1}" 
                                           class="btn btn-info btn-sm" target="_blank">
                                           📄 Libreta
                                        </a>
                                    </td>
                                </c:if>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>

            <c:if test="${empty alumnos and not empty param.nivel and empty advertencia}">
                <div class="alert alert-warning mt-3">
                    No se encontraron alumnos con los filtros seleccionados.
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>