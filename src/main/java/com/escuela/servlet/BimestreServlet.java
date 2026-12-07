package com.escuela.servlet;

import com.escuela.dao.BimestreDAO;
import com.escuela.modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/BimestreServlet")
public class BimestreServlet extends HttpServlet {

    private final BimestreDAO bimestreDAO = new BimestreDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Usuario usuario = (session != null) ? (Usuario) session.getAttribute("usuario") : null;

        if (usuario == null || !"ADMIN".equals(usuario.getRol())) {
            resp.sendRedirect(req.getContextPath() + "/vistas/login.jsp");
            return;
        }

        // Cargar el estado de los bimestres para mostrarlos en la vista
        req.setAttribute("bimestresHabilitados", bimestreDAO.obtenerEstadoBimestres());
        req.getRequestDispatcher("/vistas/admin/control_bimestres.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario == null || !"ADMIN".equals(usuario.getRol())) {
            session.setAttribute("error", "⛔ Solo el Administrador puede habilitar/cerrar bimestres.");
            resp.sendRedirect(req.getContextPath() + "/vistas/admin/dashboard.jsp");
            return;
        }

        try {
            int bimestre = Integer.parseInt(req.getParameter("bimestre"));
            String accion = req.getParameter("accion");

            if ("habilitar".equals(accion)) {
                if (bimestreDAO.habilitarBimestre(bimestre, usuario.getId())) {
                    session.setAttribute("msg", "🔓 Bimestre " + bimestre + " habilitado por 7 días.");
                } else {
                    session.setAttribute("error", "❌ No se pudo habilitar el bimestre.");
                }
            } else if ("cerrar".equals(accion)) {
                if (bimestreDAO.cerrarBimestre(bimestre)) {
                    session.setAttribute("msg", "🔒 Bimestre " + bimestre + " cerrado correctamente.");
                } else {
                    session.setAttribute("error", "❌ No se pudo cerrar el bimestre.");
                }
            }
        } catch (Exception e) {
            session.setAttribute("error", "❌ Error: " + e.getMessage());
        }
        
        resp.sendRedirect(req.getContextPath() + "/BimestreServlet");
    }
}