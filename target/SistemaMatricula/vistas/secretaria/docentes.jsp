<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Docentes</title>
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
            <h3>👨‍🏫 Gestión de Docentes</h3>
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
                <h5 class="mb-0">Listado de Docentes</h5>
                <button class="btn btn-success btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevoDocente">➕ Nuevo Docente</button>
            </div>
            <div class="card-body">
                <table class="table table-hover">
                    <thead class="table-light">
                        <tr>
                            <th>DNI</th>
                            <th>Nombre</th>
                            <th>Especialidad</th>
                            <th>Teléfono</th>
                            <th>Email</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="d" items="${docentes}">
                            <tr>
                                <td>${d.dni}</td>
                                <td>${d.apellidos}, ${d.nombres}</td>
                                <td>${d.especialidad}</td>
                                <td>${d.telefono}</td>
                                <td>${d.email}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${d.estado == 'ACTIVO'}"><span class="badge bg-success">ACTIVO</span></c:when>
                                        <c:otherwise><span class="badge bg-danger">INACTIVO</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <button type="button" class="btn btn-outline-primary btn-sm"
                                            onclick="abrirModalModificar(${d.id}, '${d.dni}', '${d.nombres}', '${d.apellidos}', '${d.especialidad}', '${d.telefono}', '${d.email}')">
                                        ✏️ Modificar
                                    </button>
                                    
                                    <c:choose>
                                        <c:when test="${d.estado == 'ACTIVO'}">
                                            <button type="button" class="btn btn-outline-danger btn-sm"
                                                    onclick="abrirModalEstado(${d.id}, '${d.nombres} ${d.apellidos}', 'baja')">
                                                🚫 Dar de Baja
                                            </button>
                                        </c:when>
                                        <c:otherwise>
                                            <button type="button" class="btn btn-outline-success btn-sm"
                                                    onclick="abrirModalEstado(${d.id}, '${d.nombres} ${d.apellidos}', 'activar')">
                                                ✅ Activar
                                            </button>
                                        </c:otherwise>
                                    </c:choose>
                                    
                                    <!-- 🚨 BOTÓN ELIMINAR -->
                                    <button type="button" class="btn btn-danger btn-sm"
                                            onclick="abrirModalEliminar(${d.id}, '${d.nombres} ${d.apellidos}')">
                                        🗑️ Eliminar
                                    </button>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- MODAL NUEVO DOCENTE -->
    <div class="modal fade" id="modalNuevoDocente" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/DocenteServlet" method="POST">
                    <input type="hidden" name="accion" value="registrar">
                    <div class="modal-header bg-success text-white">
                        <h5 class="modal-title">Registrar Docente y su Usuario</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <h6 class="text-muted">Datos Personales</h6>
                        <div class="mb-2"><label>DNI</label><input type="text" name="dni" class="form-control" required></div>
                        <div class="mb-2"><label>Nombres</label><input type="text" name="nombres" class="form-control" required></div>
                        <div class="mb-2"><label>Apellidos</label><input type="text" name="apellidos" class="form-control" required></div>
                        <div class="mb-2"><label>Especialidad</label><input type="text" name="especialidad" class="form-control"></div>
                        <div class="mb-2"><label>Teléfono</label><input type="text" name="telefono" class="form-control"></div>
                        <div class="mb-2"><label>Email</label><input type="email" name="email" class="form-control"></div>
                        
                        <hr>
                        <h6 class="text-danger">Credenciales de Acceso</h6>
                        <div class="mb-2"><label>Usuario</label><input type="text" name="username" class="form-control" required></div>
                        <div class="mb-2"><label>Contraseña</label><input type="password" name="password" class="form-control" required></div>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" class="btn btn-success">Guardar</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- MODAL MODIFICAR DOCENTE -->
    <div class="modal fade" id="modalModificarDocente" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/DocenteServlet" method="POST">
                    <input type="hidden" name="accion" value="editar">
                    <input type="hidden" name="id" id="edit-id">
                    <div class="modal-header bg-warning text-dark">
                        <h5 class="modal-title">⚠️ Modificar Docente</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row g-3">
                            <div class="col-md-4"><label>DNI</label><input type="text" name="dni" id="edit-dni" class="form-control" required></div>
                            <div class="col-md-4"><label>Nombres</label><input type="text" name="nombres" id="edit-nombres" class="form-control" required></div>
                            <div class="col-md-4"><label>Apellidos</label><input type="text" name="apellidos" id="edit-apellidos" class="form-control" required></div>
                            <div class="col-md-4"><label>Especialidad</label><input type="text" name="especialidad" id="edit-especialidad" class="form-control"></div>
                            <div class="col-md-4"><label>Teléfono</label><input type="text" name="telefono" id="edit-telefono" class="form-control"></div>
                            <div class="col-md-4"><label>Email</label><input type="email" name="email" id="edit-email" class="form-control"></div>
                        </div>
                        <hr>
                        <div class="mb-3">
                            <label class="fw-bold text-danger">Motivo de la modificación:</label>
                            <textarea name="motivo" class="form-control" rows="3" required></textarea>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-warning">Guardar Modificación</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- MODAL ACTIVAR / INACTIVAR -->
    <div class="modal fade" id="modalEstadoDocente" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/DocenteServlet" method="POST">
                    <input type="hidden" name="accion" id="estado-accion">
                    <input type="hidden" name="id" id="estado-id">
                    <div class="modal-header" id="estado-header">
                        <h5 class="modal-title" id="estado-titulo"></h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <p id="estado-mensaje"></p>
                        <label class="fw-bold">Motivo:</label>
                        <textarea name="motivo" class="form-control" rows="3" required></textarea>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn" id="estado-btn-confirmar">Confirmar</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- 🚨 MODAL ELIMINAR DOCENTE -->
    <div class="modal fade" id="modalEliminarDocente" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/DocenteServlet" method="POST">
                    <input type="hidden" name="accion" value="eliminar">
                    <input type="hidden" name="id" id="eliminar-id">
                    <div class="modal-header bg-danger text-white">
                        <h5 class="modal-title">🗑️ Eliminar Docente</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <p>¿Está seguro que desea eliminar al docente <strong id="eliminar-nombre"></strong>?</p>
                        <p class="text-muted small">Esta acción es una baja lógica. El docente desaparecerá de la lista y no podrá iniciar sesión, pero sus registros históricos se conservarán.</p>
                        <label class="fw-bold">Motivo de la eliminación:</label>
                        <textarea name="motivo" class="form-control" rows="3" required placeholder="Ej: Renuncia, despido, fin de contrato..."></textarea>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-danger">Confirmar Eliminación</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script>
        function abrirModalModificar(id, dni, nombres, apellidos, especialidad, telefono, email) {
            document.getElementById('edit-id').value = id;
            document.getElementById('edit-dni').value = dni;
            document.getElementById('edit-nombres').value = nombres;
            document.getElementById('edit-apellidos').value = apellidos;
            document.getElementById('edit-especialidad').value = especialidad;
            document.getElementById('edit-telefono').value = telefono;
            document.getElementById('edit-email').value = email;
            new bootstrap.Modal(document.getElementById('modalModificarDocente')).show();
        }

        function abrirModalEstado(id, nombre, accion) {
            document.getElementById('estado-id').value = id;
            document.getElementById('estado-accion').value = accion;
            
            var header = document.getElementById('estado-header');
            var titulo = document.getElementById('estado-titulo');
            var mensaje = document.getElementById('estado-mensaje');
            var btnConfirmar = document.getElementById('estado-btn-confirmar');
            
            if (accion === 'baja') {
                header.className = 'modal-header bg-danger text-white';
                titulo.innerText = '🚫 Dar de Baja a Docente';
                mensaje.innerText = '¿Está seguro que desea dar de baja al docente ' + nombre + '?';
                btnConfirmar.className = 'btn btn-danger';
                btnConfirmar.innerText = 'Confirmar Baja';
            } else {
                header.className = 'modal-header bg-success text-white';
                titulo.innerText = '✅ Activar Docente';
                mensaje.innerText = '¿Está seguro que desea activar al docente ' + nombre + '?';
                btnConfirmar.className = 'btn btn-success';
                btnConfirmar.innerText = 'Confirmar Activación';
            }
            
            new bootstrap.Modal(document.getElementById('modalEstadoDocente')).show();
        }
        
        function abrirModalEliminar(id, nombre) {
            document.getElementById('eliminar-id').value = id;
            document.getElementById('eliminar-nombre').innerText = nombre;
            new bootstrap.Modal(document.getElementById('modalEliminarDocente')).show();
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>