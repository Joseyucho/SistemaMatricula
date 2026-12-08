<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Tesorería - Pagos</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body { display: flex; min-height: 100vh; margin: 0; }
        .sidebar { width: 250px; background: #004080; color: white; display: flex; flex-direction: column; }
        .sidebar a { color: white; text-decoration: none; padding: 15px 20px; display: block; border-bottom: 1px solid #003366; }
        .sidebar a:hover { background: #003366; }
        .sidebar .brand { padding: 20px; font-size: 1.2rem; font-weight: bold; text-align: center; background: #003366; }
        .main-content { flex: 1; padding: 20px; background: #f8f9fa; }
        .tabla-pagos th { background-color: #343a40; color: white; }
        .filtros { display: flex; gap: 10px; align-items: flex-end; flex-wrap: wrap; }
        .filtros div { display: flex; flex-direction: column; }
        .filtros label { font-size: 0.85rem; font-weight: bold; margin-bottom: 3px; }

        @media print {
            body * { visibility: hidden; }
            #modalComprobante, #modalComprobante * { visibility: visible; }
            #modalComprobante { position: absolute; left: 0; top: 0; width: 100%; background: white !important; }
            .modal-dialog { max-width: 100%; margin: 0; }
            .modal-content { border: none; box-shadow: none; }
            .no-print { display: none !important; }
        }
    </style>
</head>
<body>

    <jsp:include page="/vistas/menu.jsp" />

    <div class="main-content">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3>💰 Tesorería y Pagos</h3>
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

        <div class="card mb-4 shadow-sm no-print">
            <div class="card-body">
                <form action="${pageContext.request.contextPath}/PagoServlet" method="GET" class="filtros">
                    <div>
                        <label>Nivel</label>
                        <select name="nivel" class="form-select form-select-sm">
                            <option value="">Todos</option>
                            <option value="PRIMARIA" ${param.nivel == 'PRIMARIA' ? 'selected' : ''}>Primaria</option>
                            <option value="SECUNDARIA" ${param.nivel == 'SECUNDARIA' ? 'selected' : ''}>Secundaria</option>
                        </select>
                    </div>
                    <div>
                        <label>Grado</label>
                        <select name="grado" class="form-select form-select-sm">
                            <option value="0">Todos</option>
                            <c:forEach var="i" begin="1" end="6">
                                <option value="${i}" ${param.grado == i ? 'selected' : ''}>${i}°</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div>
                        <label>Sección</label>
                        <select name="seccion" class="form-select form-select-sm">
                            <option value="">Todas</option>
                            <option value="A" ${param.seccion == 'A' ? 'selected' : ''}>A</option>
                            <option value="B" ${param.seccion == 'B' ? 'selected' : ''}>B</option>
                            <option value="C" ${param.seccion == 'C' ? 'selected' : ''}>C</option>
                        </select>
                    </div>
                    <div>
                        <label>DNI</label>
                        <input type="text" name="dni" value="${param.dni}" placeholder="Buscar DNI" class="form-control form-control-sm">
                    </div>
                    <div>
                        <button type="submit" class="btn btn-primary btn-sm">🔍 Buscar</button>
                    </div>
                </form>
            </div>
        </div>

        <c:if test="${not empty resultados}">
            <h5 class="mb-3">Resultados encontrados:</h5>
            <table class="table table-bordered table-hover shadow-sm mb-5 bg-white">
                <thead class="table-light">
                    <tr><th>Apellidos y Nombres</th><th>DNI</th><th>Nivel/Grado/Sección</th><th>Acción</th></tr>
                </thead>
                <tbody>
                    <c:forEach var="a" items="${resultados}">
                        <tr>
                            <td>${a.apellidos}, ${a.nombres}</td>
                            <td>${a.dni}</td>
                            <td>${a.nivel} - ${a.grado}° ${a.seccion}</td>
                            <td><a href="${pageContext.request.contextPath}/PagoServlet?alumnoId=${a.id}" class="btn btn-sm btn-success">Ver Pagos</a></td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </c:if>

        <c:if test="${empty resultados and param.nivel != null}">
            <div class="alert alert-warning no-print">No se encontraron alumnos con esos filtros.</div>
        </c:if>

        <c:if test="${not empty alumnoSel}">
            <div class="d-flex justify-content-between align-items-center mb-3 mt-5 no-print">
                <h4>Estado de cuenta: ${alumnoSel.nombres} ${alumnoSel.apellidos}</h4>
                <a href="${pageContext.request.contextPath}/PagoServlet" class="btn btn-outline-secondary btn-sm">Volver a buscar</a>
            </div>

            <c:if test="${empty pagos}">
                <div class="alert alert-warning no-print">Este alumno no tiene mensualidades generadas.</div>
            </c:if>

            <c:if test="${not empty pagos}">
                <c:set var="primerPendiente" value="0" />
                <c:forEach var="p" items="${pagos}">
                    <c:if test="${p.estado != 'PAGADO' && primerPendiente == 0}">
                        <c:set var="primerPendiente" value="${p.mes}" />
                    </c:if>
                </c:forEach>
                <c:if test="${primerPendiente == 0}"><c:set var="primerPendiente" value="-1" /></c:if>

                <table class="table table-bordered table-hover shadow-sm bg-white no-print">
                    <thead class="table-dark">
                        <tr><th>Concepto</th><th>Mes</th><th>Año</th><th>Monto</th><th>Estado</th><th>Acción</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${pagos}">
                            <tr>
                                <td>${p.concepto}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${p.mes == 1}">Enero</c:when>
                                        <c:when test="${p.mes == 2}">Febrero</c:when>
                                        <c:when test="${p.mes == 3}">Marzo</c:when>
                                        <c:when test="${p.mes == 4}">Abril</c:when>
                                        <c:when test="${p.mes == 5}">Mayo</c:when>
                                        <c:when test="${p.mes == 6}">Junio</c:when>
                                        <c:when test="${p.mes == 7}">Julio</c:when>
                                        <c:when test="${p.mes == 8}">Agosto</c:when>
                                        <c:when test="${p.mes == 9}">Septiembre</c:when>
                                        <c:when test="${p.mes == 10}">Octubre</c:when>
                                        <c:when test="${p.mes == 11}">Noviembre</c:when>
                                        <c:when test="${p.mes == 12}">Diciembre</c:when>
                                        <c:otherwise>${p.mes}</c:otherwise>
                                    </c:choose>
                                </td>
                                <td>${p.anio}</td>
                                <td>S/ ${p.monto}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${p.estado == 'PAGADO'}"><span class="badge bg-success">PAGADO</span></c:when>
                                        <c:when test="${p.estado == 'VENCIDO'}"><span class="badge bg-danger">VENCIDO</span></c:when>
                                        <c:otherwise><span class="badge bg-warning text-dark">PENDIENTE</span></c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:if test="${p.estado != 'PAGADO'}">
                                        <c:choose>
                                            <c:when test="${p.mes == primerPendiente}">
                                                <form action="${pageContext.request.contextPath}/PagoServlet" method="POST" style="display: inline;">
                                                    <input type="hidden" name="accion" value="pagar">
                                                    <input type="hidden" name="calendarioId" value="${p.id}">
                                                    <input type="hidden" name="alumnoId" value="${alumnoSel.id}">
                                                    <input type="hidden" name="mes" value="${p.mes}">
                                                    <input type="hidden" name="monto" value="${p.monto}">
                                                    <button type="submit" class="btn btn-success btn-sm" onclick="return confirm('¿Registrar pago de S/ ${p.monto}?');">💵 Pagar</button>
                                                </form>
                                            </c:when>
                                            <c:otherwise>
                                                <button class="btn btn-secondary btn-sm" disabled title="Debe pagar primero el mes más antiguo.">Bloqueado</button>
                                            </c:otherwise>
                                        </c:choose>
                                    </c:if>

                                    <c:if test="${p.estado == 'PAGADO' && sessionScope.usuario.rol == 'ADMIN'}">
                                        <!-- 🚨 BOTÓN QUE ABRE EL MODAL DE MOTIVO -->
                                        <button type="button" class="btn btn-outline-danger btn-sm" data-bs-toggle="modal" data-bs-target="#modalMotivo" onclick="setPagoId(${p.id}, ${alumnoSel.id})">
                                            🔄 Revertir
                                        </button>
                                    </c:if>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </c:if>
        </c:if>
    </div>

    <!-- 🚨 MODAL PARA PEDIR EL MOTIVO DE ANULACIÓN -->
    <div class="modal fade" id="modalMotivo" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <form action="${pageContext.request.contextPath}/PagoServlet" method="POST">
                    <input type="hidden" name="accion" value="revertir">
                    <input type="hidden" name="pagoId" id="inputPagoId">
                    <input type="hidden" name="alumnoId" id="inputAlumnoId">
                    <div class="modal-header bg-danger text-white">
                        <h5 class="modal-title">⚠️ Motivo de Anulación</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <label class="form-label fw-bold">¿Por qué se está anulando este pago?</label>
                        <textarea name="motivo" class="form-control" rows="3" required placeholder="Ej: Pago duplicado, error en el monto, etc."></textarea>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
                        <button type="submit" class="btn btn-danger">Confirmar Anulación</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- MODAL DEL COMPROBANTE -->
    <c:if test="${not empty sessionScope.comprobante_alumno}">
        <div class="modal fade" id="modalComprobante" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header ${sessionScope.comprobante_estado == 'ANULADO' ? 'bg-danger' : 'bg-success'} text-white no-print">
                        <h5 class="modal-title">${sessionScope.comprobante_estado == 'ANULADO' ? '❌ Pago Anulado' : '✅ Pago Registrado'}</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body" id="areaComprobante">
                        <div class="text-center mb-3">
                            <img src="${pageContext.request.contextPath}/img/logo_ritela.png" alt="Logo Institución" style="max-height: 80px; margin-bottom: 10px;">
                            <p class="text-muted small">RUC: 20123456789 | Av. Principal 123</p>
                            <hr>
                            <h3 class="fw-bold ${sessionScope.comprobante_estado == 'ANULADO' ? 'text-danger' : 'text-success'}">
                                ${sessionScope.comprobante_estado == 'ANULADO' ? 'RECIBO DE ANULACIÓN' : 'RECIBO DE PAGO'}
                            </h3>
                        </div>

                        <div class="row">
                            <div class="col-6">
                                <p><strong>Alumno:</strong> ${sessionScope.comprobante_alumno.nombres} ${sessionScope.comprobante_alumno.apellidos}</p>
                                <p><strong>DNI:</strong> ${sessionScope.comprobante_alumno.dni}</p>
                                <p><strong>Nivel:</strong> ${sessionScope.comprobante_alumno.nivel}</p>
                            </div>
                            <div class="col-6">
                                <p><strong>Grado/Sección:</strong> ${sessionScope.comprobante_alumno.grado}° - ${sessionScope.comprobante_alumno.seccion}</p>
                                <p><strong>Fecha:</strong> <%= new java.text.SimpleDateFormat("dd/MM/yyyy").format(new java.util.Date()) %></p>
                                <p><strong>N° Recibo:</strong> #${sessionScope.comprobante_alumno.id}${sessionScope.comprobante_mes}</p>
                            </div>
                        </div>

                        <table class="table table-bordered mt-3">
                            <thead class="table-light"><tr><th>Concepto</th><th>Mes</th><th>Monto</th></tr></thead>
                            <tbody>
                                <tr>
                                    <td>Pensión Escolar</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${sessionScope.comprobante_mes == 1}">Enero</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 2}">Febrero</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 3}">Marzo</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 4}">Abril</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 5}">Mayo</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 6}">Junio</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 7}">Julio</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 8}">Agosto</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 9}">Septiembre</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 10}">Octubre</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 11}">Noviembre</c:when>
                                            <c:when test="${sessionScope.comprobante_mes == 12}">Diciembre</c:when>
                                        </c:choose>
                                    </td>
                                    <td>S/ ${sessionScope.comprobante_monto}</td>
                                </tr>
                            </tbody>
                            <tfoot><tr><th colspan="2" class="text-end">TOTAL:</th><th>S/ ${sessionScope.comprobante_monto}</th></tr></tfoot>
                        </table>
                        
                        <!-- 🚨 MOSTRAR MOTIVO EN PANTALLA -->
                        <c:if test="${not empty sessionScope.comprobante_motivo}">
                            <div class="alert alert-danger mt-2">
                                <strong>Motivo de Anulación:</strong> ${sessionScope.comprobante_motivo}
                            </div>
                        </c:if>
                    </div>
                    <div class="modal-footer no-print">
                        <a href="${pageContext.request.contextPath}/DescargarPDFServlet?archivo=${sessionScope.comprobante_pdf}" class="btn btn-info text-white" target="_blank">📄 Descargar PDF</a>
                        <button type="button" class="btn btn-primary" onclick="window.print()">🖨️ Imprimir en Pantalla</button>
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cerrar</button>
                    </div>
                </div>
            </div>
        </div>
        <script>
            document.addEventListener("DOMContentLoaded", function() {
                var myModal = new bootstrap.Modal(document.getElementById('modalComprobante'));
                myModal.show();
            });
            function setPagoId(pagoId, alumnoId) {
                document.getElementById('inputPagoId').value = pagoId;
                document.getElementById('inputAlumnoId').value = alumnoId;
            }
        </script>
        <c:remove var="comprobante_alumno" scope="session"/>
        <c:remove var="comprobante_mes" scope="session"/>
        <c:remove var="comprobante_monto" scope="session"/>
        <c:remove var="comprobante_estado" scope="session"/>
        <c:remove var="comprobante_pdf" scope="session"/>
        <c:remove var="comprobante_motivo" scope="session"/>
    </c:if>
    
    <!-- Si no hay comprobante, solo definimos la función JS -->
    <c:if test="${empty sessionScope.comprobante_alumno}">
        <script>
            function setPagoId(pagoId, alumnoId) {
                document.getElementById('inputPagoId').value = pagoId;
                document.getElementById('inputAlumnoId').value = alumnoId;
            }
        </script>
    </c:if>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>