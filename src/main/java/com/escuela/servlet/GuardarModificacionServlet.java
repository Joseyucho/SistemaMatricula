package com.escuela.servlet;

import com.escuela.dao.NotaDAO;
import com.escuela.modelo.Nota;
import com.escuela.modelo.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/GuardarModificacionServlet")
public class GuardarModificacionServlet extends HttpServlet {

    private final NotaDAO notaDAO = new NotaDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        Usuario usuario = (Usuario) session.getAttribute("usuario");

        if (usuario == null) {
            resp.sendRedirect(req.getContextPath() + "/vistas/login.jsp");
            return;
        }

        try {
            int notaId = Integer.parseInt(req.getParameter("notaId"));
            int alumnoId = Integer.parseInt(req.getParameter("alumnoId"));
            int cursoId = Integer.parseInt(req.getParameter("cursoId"));
            int bimestre = Integer.parseInt(req.getParameter("bimestre"));
            BigDecimal nuevaNota = new BigDecimal(req.getParameter("nuevaNota"));
            String motivo = req.getParameter("motivo");

            // Obtener la nota actual antes de modificarla
            BigDecimal notaAnterior = notaDAO.obtenerNotaActual(notaId);

            // Crear objeto Nota con los datos para la auditoría
            Nota nota = new Nota();
            nota.setAlumnoId(alumnoId);
            nota.setCursoId(cursoId);
            nota.setBimestre(bimestre);

            if (notaDAO.modificarConAuditoria(notaId, nuevaNota, notaAnterior, usuario, motivo, nota)) {
                session.setAttribute("msg", "✅ Nota modificada correctamente. El cambio ha sido registrado en la auditoría.");
            } else {
                session.setAttribute("error", "❌ Error al modificar la nota.");
            }

        } catch (Exception e) {
            session.setAttribute("error", "❌ Error: " + e.getMessage());
            e.printStackTrace();
        }
        resp.sendRedirect(req.getContextPath() + "/NotaServlet");
    }
}