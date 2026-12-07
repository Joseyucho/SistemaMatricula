package com.escuela.filtros;

import com.escuela.dao.AlumnoDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebFilter(urlPatterns = {"/NotaServlet", "/AsistenciaServlet"})
public class FiltroMora implements Filter {
    
    private final AlumnoDAO dao = new AlumnoDAO();

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest r = (HttpServletRequest) req;
        HttpServletResponse s = (HttpServletResponse) res;
        
        // Evaluar solo en peticiones POST (cuando intentan guardar algo)
        if ("POST".equalsIgnoreCase(r.getMethod())) {
            String idStr = r.getParameter("alumnoId");
            if (idStr != null && !idStr.isEmpty()) {
                try {
                    int id = Integer.parseInt(idStr);
                    // Bloqueo si debe 1 o más mensualidades
                    if (dao.contarMesesAdeudados(id) >= 1) {
                        r.getSession().setAttribute("error",
                            "⛔ BLOQUEADO: El alumno tiene mensualidades impagas. Regularice en Tesorería.");
                        
                        // Redirige de vuelta a la vista en lugar de a una página bloqueada
                        s.sendRedirect(r.getContextPath() + "/NotaServlet");
                        return;
                    }
                } catch (NumberFormatException e) {
                    // Ignorar si el ID no es válido
                }
            }
        }
        chain.doFilter(req, res);
    }
}