package com.escuela.servlet;

import com.escuela.dao.AuditoriaDAO;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {
    
    private final AuditoriaDAO auditoriaDAO = new AuditoriaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            // 🚨 REGISTRAMOS LA SALIDA
            Integer sesionId = (Integer) session.getAttribute("sesionAuditId");
            if (sesionId != null) {
                auditoriaDAO.registrarSalida(sesionId);
            }
            session.invalidate();
        }
        resp.sendRedirect(req.getContextPath() + "/vistas/login.jsp");
    }
}