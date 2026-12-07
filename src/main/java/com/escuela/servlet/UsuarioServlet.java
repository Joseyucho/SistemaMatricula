package com.escuela.servlet;

import com.escuela.dao.UsuarioDAO;
import com.escuela.modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/UsuarioServlet")
public class UsuarioServlet extends HttpServlet {

    private final UsuarioDAO usuarioDAO = new UsuarioDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        Usuario usuario = (session != null) ? (Usuario) session.getAttribute("usuario") : null;

        if (usuario == null || !"ADMIN".equals(usuario.getRol())) {
            resp.sendRedirect(req.getContextPath() + "/vistas/login.jsp");
            return;
        }

        req.setAttribute("usuarios", usuarioDAO.listarTodos());
        req.getRequestDispatcher("/vistas/admin/usuarios.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String accion = req.getParameter("accion");
        HttpSession session = req.getSession();

        try {
            if ("registrar".equals(accion)) {
                Usuario u = new Usuario();
                u.setDni(req.getParameter("dni"));
                u.setNombres(req.getParameter("nombres"));
                u.setApellidos(req.getParameter("apellidos"));
                u.setTelefono(req.getParameter("telefono"));
                u.setRol(req.getParameter("rol"));
                u.setUsuario(req.getParameter("usuario"));
                String clave = req.getParameter("clave");

                if (usuarioDAO.insertarCompleto(u, clave)) {
                    session.setAttribute("msg", "✅ Usuario registrado correctamente.");
                } else {
                    session.setAttribute("error", "❌ Error al registrar. Verifique si el DNI o el Usuario ya existen.");
                }

            } else if ("activar".equals(accion) || "baja".equals(accion)) {
                int id = Integer.parseInt(req.getParameter("id"));
                boolean activo = "activar".equals(accion);
                if (usuarioDAO.cambiarEstado(id, activo)) {
                    session.setAttribute("msg", "✅ Estado del usuario actualizado.");
                } else {
                    session.setAttribute("error", "❌ Error al actualizar el estado.");
                }

            } else if ("modificar".equals(accion)) {
                Usuario u = new Usuario();
                u.setId(Integer.parseInt(req.getParameter("id")));
                u.setDni(req.getParameter("dni"));
                u.setNombres(req.getParameter("nombres"));
                u.setApellidos(req.getParameter("apellidos"));
                u.setTelefono(req.getParameter("telefono"));
                u.setRol(req.getParameter("rol"));
                u.setUsuario(req.getParameter("usuario"));
                String nuevaClave = req.getParameter("nuevaClave"); // Puede venir vacío
                
                if (usuarioDAO.actualizar(u, nuevaClave)) {
                    session.setAttribute("msg", "✅ Usuario modificado correctamente.");
                } else {
                    session.setAttribute("error", "❌ Error al modificar. Verifique si el Usuario ya está en uso.");
                }

            } else if ("eliminar".equals(accion)) {
                int id = Integer.parseInt(req.getParameter("id"));
                if (usuarioDAO.eliminar(id)) {
                    session.setAttribute("msg", "🗑️ Usuario eliminado correctamente.");
                } else {
                    session.setAttribute("error", "❌ No se puede eliminar. Puede tener registros asociados (ej. Docente). Intente desactivarlo.");
                }
            }
        } catch (Exception e) {
            session.setAttribute("error", "❌ Error: " + e.getMessage());
        }
        resp.sendRedirect(req.getContextPath() + "/UsuarioServlet");
    }
}