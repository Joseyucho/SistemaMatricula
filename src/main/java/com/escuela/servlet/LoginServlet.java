package com.escuela.servlet;

import com.escuela.dao.UsuarioDAO;
import com.escuela.dao.AuditoriaDAO;
import com.escuela.modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import org.mindrot.jbcrypt.BCrypt;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();
    private final AuditoriaDAO auditoriaDAO = new AuditoriaDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.sendRedirect(req.getContextPath() + "/login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        req.setCharacterEncoding("UTF-8");
        String usuarioStr = req.getParameter("usuario");
        String claveStr = req.getParameter("clave");

        // 1. VERIFICAR SI EL USUARIO EXISTE
        Usuario u = usuarioDAO.buscarPorUsername(usuarioStr);

        if (u == null) {
            req.setAttribute("error", "El usuario no registrado");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        // 2. VERIFICAR SI ESTÁ ACTIVO
        if (!u.isActivo()) {
            req.setAttribute("error", "El usuario fue desactivado por seguridad, ponte en contacto con el administrador del sistema");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        // 3. VERIFICAR CONTRASEÑA
        if (!BCrypt.checkpw(claveStr, u.getClave())) {
            req.setAttribute("error", "Contraseña y/o usuario incorrectos, verifica e intenta otra vez");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        // 4. LOGIN EXITOSO
        HttpSession session = req.getSession(true);
        session.setAttribute("usuario", u);
        
        // Registrar auditoría
        try {
            String ip = req.getRemoteAddr();
            int sesionId = auditoriaDAO.registrarIngreso(u, ip);
            session.setAttribute("sesionAuditId", sesionId);
        } catch (Exception e) {
            System.err.println("No se pudo registrar la auditoría: " + e.getMessage());
        }
        
        // 5. REDIRIGIR SEGÚN EL ROL
        String rol = u.getRol().toLowerCase();
        
        if ("docente".equals(rol)) {
            resp.sendRedirect(req.getContextPath() + "/vistas/docente/dashboard.jsp");
        } else if ("admin".equals(rol)) {
            resp.sendRedirect(req.getContextPath() + "/vistas/admin/dashboard.jsp");
        } else if ("director".equals(rol)) {
            resp.sendRedirect(req.getContextPath() + "/ReporteServlet");
        } else if ("tesoreria".equals(rol)) {
            resp.sendRedirect(req.getContextPath() + "/vistas/tesoreria/dashboard.jsp");
        } else if ("secretaria".equals(rol)) {
            resp.sendRedirect(req.getContextPath() + "/vistas/secretaria/dashboard.jsp");
        } else {
            resp.sendRedirect(req.getContextPath() + "/vistas/login.jsp");
        }
    }
}