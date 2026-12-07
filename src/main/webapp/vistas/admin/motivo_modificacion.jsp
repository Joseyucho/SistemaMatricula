<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Modificar Nota</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex justify-content-center align-items-center" style="height: 100vh;">

    <div class="card shadow-lg" style="width: 500px;">
        <div class="card-header bg-warning text-dark">
            <h5>⚠️ Modificar Nota Existente</h5>
        </div>
        <div class="card-body">
            <p>El estudiante ya cuenta con una nota registrada para este curso y bimestre.</p>
            <p class="text-danger small">Esta modificación será registrada y notificada al Director y Administrador.</p>
            
            <form action="${pageContext.request.contextPath}/GuardarModificacionServlet" method="POST">
                <input type="hidden" name="notaId" value="${notaId}">
                <input type="hidden" name="alumnoId" value="${alumnoId}">
                <input type="hidden" name="cursoId" value="${cursoId}">
                <input type="hidden" name="bimestre" value="${bimestre}">
                <input type="hidden" name="nuevaNota" value="${nuevaNota}">

                <div class="mb-3">
                    <label class="form-label fw-bold">Motivo de la modificación:</label>
                    <textarea name="motivo" class="form-control" rows="3" required placeholder="Ej: Error al digitar, revisión de examen, etc."></textarea>
                </div>

                <div class="d-flex justify-content-end gap-2">
                    <a href="${pageContext.request.contextPath}/NotaServlet" class="btn btn-secondary">Cancelar</a>
                    <button type="submit" class="btn btn-warning">Confirmar Modificación</button>
                </div>
            </form>
        </div>
    </div>

</body>
</html>