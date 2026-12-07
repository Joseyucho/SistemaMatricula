<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Motivo de Modificación</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex justify-content-center align-items-center" style="height: 100vh;">
    <div class="card shadow" style="width: 500px;">
        <div class="card-header bg-warning text-dark">
            <h5>⚠️ Motivo de Modificación de Alumno</h5>
        </div>
        <div class="card-body">
            <p>Estás modificando los datos del alumno <strong>${alumnoEditar.nombres} ${alumnoEditar.apellidos}</strong>.</p>
            <p class="text-danger small">Esta modificación quedará registrada en la auditoría con tu usuario e IP.</p>
            
            <form action="${pageContext.request.contextPath}/AlumnoServlet" method="POST">
                <input type="hidden" name="accion" value="editar">
                <input type="hidden" name="id" value="${alumnoEditar.id}">
                <input type="hidden" name="dni" value="${alumnoEditar.dni}">
                <input type="hidden" name="nombres" value="${alumnoEditar.nombres}">
                <input type="hidden" name="apellidos" value="${alumnoEditar.apellidos}">
                <input type="hidden" name="direccion" value="${alumnoEditar.direccion}">
                <input type="hidden" name="telefono" value="${alumnoEditar.telefono}">
                <input type="hidden" name="apoderado" value="${alumnoEditar.apoderado}">
                <input type="hidden" name="nivel" value="${alumnoEditar.nivel}">
                <input type="hidden" name="grado" value="${alumnoEditar.grado}">
                <input type="hidden" name="seccion" value="${alumnoEditar.seccion}">

                <label class="fw-bold">Motivo de la modificación:</label>
                <textarea name="motivo" class="form-control mb-3" rows="3" required placeholder="Ej: Corrección de DNI, cambio de apoderado, etc."></textarea>

                <div class="d-flex justify-content-end gap-2">
                    <a href="${pageContext.request.contextPath}/AlumnoServlet" class="btn btn-secondary">Cancelar</a>
                    <button type="submit" class="btn btn-warning">Confirmar Modificación</button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>