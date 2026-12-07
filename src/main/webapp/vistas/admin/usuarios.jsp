<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Usuarios</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { display: flex; min-height: 100vh; margin: 0; }
        .sidebar { width: 250px; background: #004080; color: white; display: flex; flex-direction: column; }
        .sidebar a { color: white; text-decoration: none; padding: 15px 20px; display: block; border-bottom: 1px solid #003366; }
        .sidebar a:hover { background: #003366; }
        .sidebar .brand { padding: 20px; font-size: 1.2rem; font-weight: bold; text-align: center; background: #003366; }
        .main-content { flex: 1; padding: 20px; background: #f8f9fa; }
        
        /* Estilos para centrar los botones de acción */
        .acciones-container { display: flex; justify-content: center; gap: 5px; }
    </style>
</head>
<body>

    <jsp:include page="/vistas/menu.jsp" />

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3>👤 Gestión de Usuarios del Sistema</h3>
            <div>
                <span class="badge bg-primary p-2 me-2">${sessionScope.usuario.nombreCompleto} (${sessionScope.usuario.rol})</span>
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
                <h5 class="mb-0">Listado de Usuarios</h5>
                <button class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevoUsuario">➕ Nuevo Usuario</button>
            </div>
            <div class="card-body">
                <table class="table table-hover align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>DNI</th>
                            <th>Nombres y Apellidos</th>
                            <th>Teléfono</th>
                            <th>Cargo / Rol</th>
                            <th>Usuario</th>
                            <th>Estado</th>
                            <th class="text-center">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="u" items="${usuarios}">
                            <tr>
                                <td>${u.dni}</td>
                                <td>${u.apellidos}, ${u.nombres}</td>
                                <td>${u.telefono}</td>
                                <td><span class="badge bg-secondary">${u.rol}</span></td>
                                <td>${u.usuario}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${u.activo}"><span class="badge bg-success">ACTIVO</span></c:when>
                                        <c:otherwise><span class="badge bg-danger">INACTIVO</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="text-center">
                                    <div class="acciones-container">
                                        <!-- 🚨 BOTÓN MODIFICAR -->
                                        <button type="button" class="btn btn-sm btn-outline-primary" 
                                                onclick="abrirModalModificar(${u.id}, '${u.dni}', '${u.nombres}', '${u.apellidos}', '${u.telefono}', '${u.rol}', '${u.usuario}')"
                                                title="Modificar datos">
                                            ✏️
                                        </button>
                                        
                                        <!-- BOTÓN ACTIVAR / DESACTIVAR -->
                                        <c:choose>
                                            <c:when test="${u.activo}">
                                                <form action="${pageContext.request.contextPath}/UsuarioServlet" method="POST" style="display:inline;">
                                                    <input type="hidden" name="accion" value="baja">
                                                    <input type="hidden" name="id" value="${u.id}">
                                                    <button type="submit" class="btn btn-sm btn-outline-warning" onclick="return confirm('¿Desactivar acceso a este usuario?');" title="Desactivar">
                                                        🚫
                                                    </button>
                                                </form>
                                            </c:when>
                                            <c:otherwise>
                                                <form action="${pageContext.request.contextPath}/UsuarioServlet" method="POST" style="display:inline;">
                                                    <input type="hidden" name="accion" value="activar">
                                                    <input type="hidden" name="id" value="${u.id}">
                                                    <button type="submit" class="btn btn-sm btn-outline-success" title="Activar">
                                                        ✅
                                                    </button>
                                                </form>
                                            </c:otherwise>
                                        </c:choose>

                                        <!-- 🚨 BOTÓN ELIMINAR -->
                                        <button type="button" class="btn btn-sm btn-outline-danger" 
                                                onclick="abrirModalEliminar(${u.id}, '${u.nombres} ${u.apellidos}')"
                                                title="Eliminar usuario">
                                            🗑️
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- 🚨 MODAL NUEVO USUARIO -->
    <div class="modal fade" id="modalNuevoUsuario" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/UsuarioServlet" method="POST">
                    <input type="hidden" name="accion" value="registrar">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title">Registrar Nuevo Usuario</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row g-3">
                            <div class="col-md-4"><label>DNI</label><input type="text" name="dni" class="form-control" required></div>
                            <div class="col-md-4"><label>Nombres</label><input type="text" name="nombres" class="form-control" required></div>
                            <div class="col-md-4"><label>Apellidos</label><input type="text" name="apellidos" class="form-control" required></div>
                            <div class="col-md-4"><label>Teléfono</label><input type="text" name="telefono" class="form-control"></div>
                            <div class="col-md-4">
                                <label>Cargo / Rol</label>
                                <select name="rol" class="form-select" required>
                                    <option value="">Seleccione...</option>
                                    <option value="DIRECTOR">Director</option>
                                    <option value="SECRETARIA">Secretaría</option>
                                    <option value="TESORERIA">Tesorería</option>
                                    <option value="DOCENTE">Docente</option>
                                    <option value="ADMIN">Administrador</option>
                                </select>
                            </div>
                            <div class="col-md-6 mt-3"><label>Usuario</label><input type="text" name="usuario" class="form-control" required></div>
                            <div class="col-md-6 mt-3"><label>Contraseña</label><input type="password" name="clave" class="form-control" required></div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="submit" class="btn btn-primary">Guardar Usuario</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- 🚨 MODAL MODIFICAR USUARIO -->
    <div class="modal fade" id="modalModificarUsuario" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/UsuarioServlet" method="POST">
                    <input type="hidden" name="accion" value="modificar">
                    <input type="hidden" name="id" id="edit-id">
                    <div class="modal-header bg-warning text-dark">
                        <h5 class="modal-title">Modificar Usuario</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row g-3">
                            <div class="col-md-4"><label>DNI</label><input type="text" name="dni" id="edit-dni" class="form-control" required></div>
                            <div class="col-md-4"><label>Nombres</label><input type="text" name="nombres" id="edit-nombres" class="form-control" required></div>
                            <div class="col-md-4"><label>Apellidos</label><input type="text" name="apellidos" id="edit-apellidos" class="form-control" required></div>
                            <div class="col-md-4"><label>Teléfono</label><input type="text" name="telefono" id="edit-telefono" class="form-control"></div>
                            <div class="col-md-4">
                                <label>Cargo / Rol</label>
                                <select name="rol" id="edit-rol" class="form-select" required>
                                    <option value="DIRECTOR">Director</option>
                                    <option value="SECRETARIA">Secretaría</option>
                                    <option value="TESORERIA">Tesorería</option>
                                    <option value="DOCENTE">Docente</option>
                                    <option value="ADMIN">Administrador</option>
                                </select>
                            </div>
                            <div class="col-md-4"><label>Usuario</label><input type="text" name="usuario" id="edit-usuario" class="form-control" required></div>
                            <div class="col-md-6 mt-3">
                                <label>Nueva Contraseña (Opcional)</label>
                                <input type="password" name="nuevaClave" class="form-control" placeholder="Dejar vacío para mantener la actual">
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-warning">Guardar Cambios</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- 🚨 MODAL ELIMINAR USUARIO -->
    <div class="modal fade" id="modalEliminarUsuario" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/UsuarioServlet" method="POST">
                    <input type="hidden" name="accion" value="eliminar">
                    <input type="hidden" name="id" id="del-id">
                    <div class="modal-header bg-danger text-white">
                        <h5 class="modal-title">🗑️ Eliminar Usuario</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <p>¿Está seguro que desea eliminar al usuario <strong id="del-nombre"></strong>?</p>
                        <p class="text-danger small">Esta acción es permanente. Si el usuario tiene registros asociados (como docente), la eliminación podría fallar.</p>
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
        function abrirModalModificar(id, dni, nombres, apellidos, telefono, rol, usuario) {
            document.getElementById('edit-id').value = id;
            document.getElementById('edit-dni').value = dni;
            document.getElementById('edit-nombres').value = nombres;
            document.getElementById('edit-apellidos').value = apellidos;
            document.getElementById('edit-telefono').value = telefono;
            document.getElementById('edit-rol').value = rol;
            document.getElementById('edit-usuario').value = usuario;
            new bootstrap.Modal(document.getElementById('modalModificarUsuario')).show();
        }

        function abrirModalEliminar(id, nombre) {
            document.getElementById('del-id').value = id;
            document.getElementById('del-nombre').innerText = nombre;
            new bootstrap.Modal(document.getElementById('modalEliminarUsuario')).show();
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>