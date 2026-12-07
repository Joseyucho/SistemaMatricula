package com.escuela.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.OutputStream;

@WebServlet("/DescargarPDFServlet")
public class DescargarPDFServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String archivoNombre = request.getParameter("archivo");
        
        if (archivoNombre == null || archivoNombre.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Archivo no especificado.");
            return;
        }

        // Ruta de la carpeta donde guardamos los PDFs (debe coincidir con PDFGenerator)
        String carpeta = "C:/comprobantes_colegio/";
        File archivo = new File(carpeta + archivoNombre);

        if (!archivo.exists()) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "El comprobante no existe.");
            return;
        }

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + archivoNombre + "\"");
        response.setContentLength((int) archivo.length());

        try (FileInputStream inStream = new FileInputStream(archivo);
             OutputStream outStream = response.getOutputStream()) {
             
            byte[] buffer = new byte[4096];
            int bytesRead;
            while ((bytesRead = inStream.read(buffer)) != -1) {
                outStream.write(buffer, 0, bytesRead);
            }
        }
    }
}