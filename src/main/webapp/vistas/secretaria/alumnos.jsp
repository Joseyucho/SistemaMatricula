<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Gestión de Alumnos</title>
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
            <h3>👥 Gestión de Alumnos</h3>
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
                <h5 class="mb-0">Listado de Alumnos</h5>
                <button class="btn btn-primary btn-sm" data-bs-toggle="modal" data-bs-target="#modalNuevoAlumno">➕ Nuevo Alumno</button>
            </div>
            <div class="card-body">
                <table class="table table-hover">
                    <thead class="table-light">
                        <tr>
                            <th>DNI</th>
                            <th>Apellidos y Nombres</th>
                            <th>Nivel</th>
                            <th>Grado</th>
                            <th>Sección</th>
                            <th>Apoderado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="a" items="${alumnos}">
                            <tr>
                                <td>${a.dni}</td>
                                <td>${a.apellidos}, ${a.nombres}</td>
                                <td><span class="badge bg-info">${a.nivel}</span></td>
                                <td>${a.grado}°</td>
                                <td>${a.seccion}</td>
                                <td>${a.apoderado}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/NotaServlet?dni=${a.dni}" class="btn btn-outline-danger btn-sm">📝 Notas</a>
                                    <a href="${pageContext.request.contextPath}/PagoServlet?alumnoId=${a.id}" class="btn btn-outline-warning btn-sm">💰 Pagos</a>
                                    
                                    <!-- 🚨 BOTÓN MODIFICAR -->
                                    <button type="button" class="btn btn-outline-primary btn-sm" 
                                            onclick="abrirModalModificar(${a.id}, '${a.dni}', '${a.nombres}', '${a.apellidos}', '${a.direccion}', '${a.telefono}', '${a.apoderado}', '${a.nivel}', ${a.grado}, '${a.seccion}')">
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

    <!-- ============================================== -->
    <!-- MODAL PARA MODIFICAR ALUMNO (Pide el motivo)   -->
    <!-- ============================================== -->
    <div class="modal fade" id="modalModificarAlumno" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/AlumnoServlet" method="POST">
                    <input type="hidden" name="accion" value="editar">
                    
                    <div class="modal-header bg-warning text-dark">
                        <h5 class="modal-title">⚠️ Modificar Datos del Alumno</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <!-- Datos del alumno -->
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label>ID</label>
                                <input type="text" name="id" id="edit-id" class="form-control" readonly>
                            </div>
                            <div class="col-md-4">
                                <label>DNI</label>
                                <input type="text" name="dni" id="edit-dni" class="form-control" required>
                            </div>
                            <div class="col-md-4">
                                <label>Nombres</label>
                                <input type="text" name="nombres" id="edit-nombres" class="form-control" required>
                            </div>
                            <div class="col-md-4">
                                <label>Apellidos</label>
                                <input type="text" name="apellidos" id="edit-apellidos" class="form-control" required>
                            </div>
                            <div class="col-md-4">
                                <label>Dirección</label>
                                <input type="text" name="direccion" id="edit-direccion" class="form-control">
                            </div>
                            <div class="col-md-4">
                                <label>Teléfono</label>
                                <input type="text" name="telefono" id="edit-telefono" class="form-control">
                            </div>
                            <div class="col-md-4">
                                <label>Apoderado</label>
                                <input type="text" name="apoderado" id="edit-apoderado" class="form-control">
                            </div>
                            <div class="col-md-4">
                                <label>Nivel</label>
                                <select name="nivel" id="edit-nivel" class="form-select">
                                    <option value="PRIMARIA">Primaria</option>
                                    <option value="SECUNDARIA">Secundaria</option>
                                </select>
                            </div>
                            <div class="col-md-2">
                                <label>Grado</label>
                                <input type="number" name="grado" id="edit-grado" class="form-control" min="1" max="6" required>
                            </div>
                            <div class="col-md-2">
                                <label>Sección</label>
                                <input type="text" name="seccion" id="edit-seccion" class="form-control" required>
                            </div>
                        </div>
                        
                        <hr>
                        
                        <!-- 🚨 MOTIVO DE MODIFICACIÓN -->
                        <div class="mb-3">
                            <label class="fw-bold text-danger">Motivo de la modificación:</label>
                            <textarea name="motivo" class="form-control" rows="3" required placeholder="Ej: Corrección de DNI, cambio de apoderado, etc."></textarea>
                            <small class="text-muted">Este cambio será registrado en la auditoría con su usuario e IP.</small>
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

    <!-- Script para llenar los datos del Modal -->
    <script>
        function abrirModalModificar(id, dni, nombres, apellidos, direccion, telefono, apoderado, nivel, grado, seccion) {
            document.getElementById('edit-id').value = id;
            document.getElementById('edit-dni').value = dni;
            document.getElementById('edit-nombres').value = nombres;
            document.getElementById('edit-apellidos').value = apellidos;
            document.getElementById('edit-direccion').value = direccion;
            document.getElementById('edit-telefono').value = telefono;
            document.getElementById('edit-apoderado').value = apoderado;
            document.getElementById('edit-nivel').value = nivel;
            document.getElementById('edit-grado').value = grado;
            document.getElementById('edit-seccion').value = seccion;
            
            var myModal = new bootstrap.Modal(document.getElementById('modalModificarAlumno'));
            myModal.show();
        }
    </script>

    <!-- MODAL PARA NUEVO ALUMNO (El que ya tenías) -->
    <div class="modal fade" id="modalNuevoAlumno" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/AlumnoServlet" method="POST">
                    <input type="hidden" name="accion" value="registrar">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title">Matricular Nuevo Alumno</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row g-3">
                            <div class="col-md-4">
                                <label>DNI</label>
                                <input type="text" name="dni" class="form-control" required>
                            </div>
                            <div class="col-md-4">
                                <label>Nombres</label>
                                <input type="text" name="nombres" class="form-control" required>
                            </div>
                            <div class="col-md-4">
                                <label>Apellidos</label>
                                <input type="text" name="apellidos" class="form-control" required>
                            </div>
                            <div class="col-md-6">
                                <label>Dirección</label>
                                <input type="text" name="direccion" class="form-control">
                            </div>
                            <div class="col-md-6">
                                <label>Apoderado</label>
                                <input type="text" name="apoderado" class="form-control">
                            </div>
                            <div class="col-md-4">
                                <label>Teléfono</label>
                                <input type="text" name="telefono" class="form-control">
                            </div>
                            <div class="col-md-2">
                                <label>Nivel</label>
                                <select name="nivel" class="form-select">
                                    <option value="PRIMARIA">Primaria</option>
                                    <option value="SECUNDARIA">Secundaria</option>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label>Grado</label>
                                <select name="grado" class="form-select">
                                    <c:forEach var="i" begin="1" end="6">
                                        <option value="${i}">${i}°</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-3">
                                <label>Sección</label>
                                <select name="seccion" class="form-select">
                                    <option value="A">A</option>
                                    <option value="B">B</option>
                                    <option value="C">C</option>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-primary">Registrar y generar calendario</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>