package com.escuela.servlet;

import com.escuela.dao.AuditoriaDAO;
import com.escuela.modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/AuditoriaServlet")
public class AuditoriaServlet extends HttpServlet {

    private final AuditoriaDAO auditoriaDAO = new AuditoriaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Usuario usuario = (session != null) ? (Usuario) session.getAttribute("usuario") : null;

        if (usuario == null || (!"ADMIN".equals(usuario.getRol()) && !"DIRECTOR".equals(usuario.getRol()))) {
            resp.sendRedirect(req.getContextPath() + "/vistas/login.jsp");
            return;
        }

        // Datos existentes
        req.setAttribute("auditoriaNotas", auditoriaDAO.listarAuditoriaNotas());
        req.setAttribute("auditoriaAlumnos", auditoriaDAO.listarModificacionesAlumnos());
        req.setAttribute("auditoriaSesiones", auditoriaDAO.listarSesiones());
        
        // NUEVOS DATOS PARA PAGOS
        req.setAttribute("auditoriaPagos", auditoriaDAO.listarPagosRealizados());
        req.setAttribute("auditoriaAnulados", auditoriaDAO.listarPagosAnulados());

        // 🚨 IMPORTANTE: Redirigir al archivo auditoria.jsp
        req.getRequestDispatcher("/vistas/admin/auditoria.jsp").forward(req, resp);
    }
}