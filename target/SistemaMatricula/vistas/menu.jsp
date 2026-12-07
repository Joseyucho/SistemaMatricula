<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page import="com.escuela.modelo.Usuario" %>
<%
    Usuario u = (Usuario) session.getAttribute("usuario");
    String rol = (u != null) ? u.getRol() : "";
    request.setAttribute("rolActual", rol);
%>
<div class="sidebar">
    <div class="brand">🎓 Sistema Matrícula</div>
    
    <c:choose>
        <c:when test="${rolActual == 'ADMIN'}">
            <a href="${pageContext.request.contextPath}/vistas/admin/dashboard.jsp">🏠 Inicio</a>
            <a href="${pageContext.request.contextPath}/AlumnoServlet">👥 Alumnos</a>
            <a href="${pageContext.request.contextPath}/DocenteServlet">👨‍🏫 Docentes</a>
            <a href="${pageContext.request.contextPath}/CursoServlet">📚 Cursos</a>
            <a href="${pageContext.request.contextPath}/PagoServlet">💰 Tesorería</a>
            <a href="${pageContext.request.contextPath}/UsuarioServlet">👤 Usuarios</a>
            <a href="${pageContext.request.contextPath}/NotaServlet">📝 Notas</a>
            <a href="${pageContext.request.contextPath}/ReporteServlet">📊 Reportes</a>
            <a href="${pageContext.request.contextPath}/AuditoriaServlet">🔍 Auditoría</a>
            <a href="${pageContext.request.contextPath}/BimestreServlet" style="background: #003366;">⚙️ Control Bimestres</a>
           
        </c:when>
        
        <c:when test="${rolActual == 'DOCENTE'}">
            <a href="${pageContext.request.contextPath}/vistas/docente/dashboard.jsp">🏠 Inicio</a>
            <a href="${pageContext.request.contextPath}/NotaServlet">📝 Mis Notas</a>
            <a href="${pageContext.request.contextPath}/AsistenciaServlet">📅 Mi Asistencia</a>
        </c:when>
        
        <c:when test="${rolActual == 'DIRECTOR'}">
            <a href="${pageContext.request.contextPath}/ReporteServlet">🏠 Inicio</a>
            <a href="${pageContext.request.contextPath}/NotaServlet">📝 Notas</a>
            <a href="${pageContext.request.contextPath}/ReporteServlet">📊 Reportes</a>
            <a href="${pageContext.request.contextPath}/AuditoriaServlet">🔍 Auditoría</a>
        </c:when>
        
        <c:when test="${rolActual == 'TESORERIA'}">
            <a href="${pageContext.request.contextPath}/vistas/tesoreria/dashboard.jsp">🏠 Inicio</a>
            <a href="${pageContext.request.contextPath}/PagoServlet">💰 Pagos</a>
        </c:when>
        
        <c:when test="${rolActual == 'SECRETARIA'}">
            <a href="${pageContext.request.contextPath}/vistas/secretaria/dashboard.jsp">🏠 Inicio</a>
            <a href="${pageContext.request.contextPath}/AlumnoServlet">👥 Alumnos</a>
            <a href="${pageContext.request.contextPath}/DocenteServlet">👨‍🏫 Docentes</a>
            <a href="${pageContext.request.contextPath}/CursoServlet">📚 Cursos</a>
        </c:when>
    </c:choose>
</div>