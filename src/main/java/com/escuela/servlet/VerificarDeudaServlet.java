package com.escuela.servlet;

import com.escuela.facade.MatriculaFacade;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/VerificarDeudaServlet")
public class VerificarDeudaServlet extends HttpServlet {

    private final MatriculaFacade facade = new MatriculaFacade();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws ServletException, IOException {
        
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");
        
        try {
            int alumnoId = Integer.parseInt(req.getParameter("alumnoId"));
            int mesesDeuda = facade.mesesAdeudados(alumnoId);
            boolean bloqueado = mesesDeuda >= 1;

            try (PrintWriter out = resp.getWriter()) {
                out.print("{\"bloqueado\": " + bloqueado + ", \"mesesDeuda\": " + mesesDeuda + "}");
            }
        } catch (Exception e) {
            resp.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            try (PrintWriter out = resp.getWriter()) {
                out.print("{\"error\": \"" + e.getMessage() + "\"}");
            }
        }
    }
}