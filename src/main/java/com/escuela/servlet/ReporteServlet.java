package com.escuela.servlet;

import com.escuela.util.ReporteUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/ReporteServlet")
public class ReporteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        String tipo = req.getParameter("tipo");

        if (tipo == null || tipo.isEmpty()) {
            req.getRequestDispatcher("/vistas/director/reportes.jsp").forward(req, resp);
            return;
        }

        try {
            Map<String, Object> parametros = new HashMap<>();

            // Capturamos filtros comunes
            String nivel = req.getParameter("nivel");
            String gradoStr = req.getParameter("grado");
            String seccion = req.getParameter("seccion");
            
            String nivelParam = (nivel != null && !nivel.isEmpty()) ? nivel : "%";
            String gradoParam = (gradoStr != null && !gradoStr.equals("0")) ? gradoStr : "%";
            String seccionParam = (seccion != null && !seccion.isEmpty()) ? seccion : "%";

            if ("matricula".equals(tipo)) {
                parametros.put("TITULO", "REPORTE GENERAL DE MATRÍCULA");
                parametros.put("NIVEL", nivelParam);
                parametros.put("GRADO", gradoParam);
                parametros.put("SECCION", seccionParam);
                ReporteUtil.generarPDF(resp, "reporte_matricula.jrxml", parametros, "Reporte_Matricula.pdf");
                
            } else if ("pagos".equals(tipo)) {
                String filtro = req.getParameter("filtro");
                if (filtro == null) filtro = "";
                parametros.put("TITULO", "REPORTE GENERAL DE PAGOS");
                parametros.put("FILTRO", "%" + filtro.trim() + "%");
                ReporteUtil.generarPDF(resp, "reporte_pagos.jrxml", parametros, "Reporte_Pagos.pdf");
                
            } else if ("alumnos".equals(tipo)) {
                parametros.put("TITULO", "LISTADO GENERAL DE ALUMNOS");
                parametros.put("NIVEL", nivelParam);
                parametros.put("GRADO", gradoParam);
                parametros.put("SECCION", seccionParam);
                ReporteUtil.generarPDF(resp, "reporte_alumnos.jrxml", parametros, "Listado_Alumnos.pdf");
                
            } else {
                req.setAttribute("error", "El tipo de reporte '" + tipo + "' no es válido.");
                req.getRequestDispatcher("/vistas/director/reportes.jsp").forward(req, resp);
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("error", "Error al generar el PDF: " + e.getMessage());
            req.getRequestDispatcher("/vistas/director/reportes.jsp").forward(req, resp);
        }
    }
}