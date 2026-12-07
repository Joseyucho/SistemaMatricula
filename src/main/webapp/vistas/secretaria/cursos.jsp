<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Cursos</title>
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
            <h3>📚 Gestión de Cursos</h3>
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

        <div class="card shadow-sm">
            <div class="card-header bg-white d-flex justify-content-between align-items-center">
                <h5 class="mb-0">Cursos registrados</h5>
                <button class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevoCurso">➕ Nuevo Curso</button>
            </div>
            <div class="card-body">
                <table class="table table-hover">
                    <thead class="table-light">
                        <tr>
                            <th>Curso</th>
                            <th>Nivel</th>
                            <th>Grado</th>
                            <th>Sección</th>
                            <th>Docente</th>
                            <th>Horario</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="c" items="${cursos}">
                            <tr>
                                <td>${c.nombre}</td>
                                <td>${c.nivel}</td>
                                <td>${c.grado}°</td>
                                <td>${c.seccion}</td>
                                <td>${c.docenteId}</td>
                                <td>${c.horaInicio} - ${c.horaFin} (${c.diaSemana})</td>
                                <td>
                                    <!-- 🚨 BOTÓN MODIFICAR -->
                                    <button type="button" class="btn btn-outline-primary btn-sm"
                                            onclick="abrirModalModificar(${c.id}, '${c.nombre}', '${c.nivel}', ${c.grado}, '${c.seccion}', ${c.docenteId}, '${c.horaInicio}', '${c.horaFin}', '${c.diaSemana}')">
                                        ✏️ Modificar
                                    </button>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- MODAL NUEVO CURSO (Original) -->
    <div class="modal fade" id="modalNuevoCurso" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/CursoServlet" method="POST">
                    <input type="hidden" name="accion" value="registrar">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title">Registrar Curso</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-2"><label>Nombre</label><input type="text" name="nombre" class="form-control" required></div>
                        <div class="mb-2"><label>Nivel</label>
                            <select name="nivel" class="form-select">
                                <option value="PRIMARIA">Primaria</option>
                                <option value="SECUNDARIA">Secundaria</option>
                            </select>
                        </div>
                        <div class="mb-2"><label>Grado</label>
                            <select name="grado" class="form-select">
                                <c:forEach var="i" begin="1" end="6">
                                    <option value="${i}">${i}°</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-2"><label>Sección</label>
                            <select name="seccion" class="form-select">
                                <option value="A">A</option>
                                <option value="B">B</option>
                                <option value="C">C</option>
                            </select>
                        </div>
                        <div class="mb-2"><label>Docente</label>
                            <select name="docenteId" class="form-select">
                                <c:forEach var="d" items="${docentes}">
                                    <option value="${d.id}">${d.apellidos}, ${d.nombres}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-2"><label>Hora Inicio</label><input type="time" name="horaInicio" class="form-control" required></div>
                        <div class="mb-2"><label>Hora Fin</label><input type="time" name="horaFin" class="form-control" required></div>
                        <div class="mb-2"><label>Día</label>
                            <select name="diaSemana" class="form-select">
                                <option value="LUNES">Lunes</option>
                                <option value="MARTES">Martes</option>
                                <option value="MIERCOLES">Miércoles</option>
                                <option value="JUEVES">Jueves</option>
                                <option value="VIERNES">Viernes</option>
                            </select>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" class="btn btn-primary">Guardar</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- 🚨 MODAL MODIFICAR CURSO -->
    <div class="modal fade" id="modalModificarCurso" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/CursoServlet" method="POST">
                    <input type="hidden" name="accion" value="editar">
                    <input type="hidden" name="id" id="edit-id">
                    <div class="modal-header bg-warning text-dark">
                        <h5 class="modal-title">Modificar Curso</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-2"><label>Nombre</label><input type="text" name="nombre" id="edit-nombre" class="form-control" required></div>
                        <div class="mb-2"><label>Nivel</label>
                            <select name="nivel" id="edit-nivel" class="form-select">
                                <option value="PRIMARIA">Primaria</option>
                                <option value="SECUNDARIA">Secundaria</option>
                            </select>
                        </div>
                        <div class="mb-2"><label>Grado</label>
                            <select name="grado" id="edit-grado" class="form-select">
                                <c:forEach var="i" begin="1" end="6">
                                    <option value="${i}">${i}°</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-2"><label>Sección</label>
                            <select name="seccion" id="edit-seccion" class="form-select">
                                <option value="A">A</option>
                                <option value="B">B</option>
                                <option value="C">C</option>
                            </select>
                        </div>
                        <div class="mb-2"><label>Docente</label>
                            <select name="docenteId" id="edit-docenteId" class="form-select">
                                <c:forEach var="d" items="${docentes}">
                                    <option value="${d.id}">${d.apellidos}, ${d.nombres}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="mb-2"><label>Hora Inicio</label><input type="time" name="horaInicio" id="edit-horaInicio" class="form-control" required></div>
                        <div class="mb-2"><label>Hora Fin</label><input type="time" name="horaFin" id="edit-horaFin" class="form-control" required></div>
                        <div class="mb-2"><label>Día</label>
                            <select name="diaSemana" id="edit-diaSemana" class="form-select">
                                <option value="LUNES">Lunes</option>
                                <option value="MARTES">Martes</option>
                                <option value="MIERCOLES">Miércoles</option>
                                <option value="JUEVES">Jueves</option>
                                <option value="VIERNES">Viernes</option>
                            </select>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" class="btn btn-warning">Guardar Modificación</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        function abrirModalModificar(id, nombre, nivel, grado, seccion, docenteId, horaInicio, horaFin, diaSemana) {
            document.getElementById('edit-id').value = id;
            document.getElementById('edit-nombre').value = nombre;
            document.getElementById('edit-nivel').value = nivel;
            document.getElementById('edit-grado').value = grado;
            document.getElementById('edit-seccion').value = seccion;
            document.getElementById('edit-docenteId').value = docenteId;
            document.getElementById('edit-horaInicio').value = horaInicio;
            document.getElementById('edit-horaFin').value = horaFin;
            document.getElementById('edit-diaSemana').value = diaSemana;
            new bootstrap.Modal(document.getElementById('modalModificarCurso')).show();
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>