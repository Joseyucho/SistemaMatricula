package com.escuela.util;

import com.escuela.conexion.ConexionBD;
import jakarta.servlet.http.HttpServletResponse;
import net.sf.jasperreports.engine.*;
import net.sf.jasperreports.engine.JREmptyDataSource; // 🚨 IMPORT CORREGIDO
import net.sf.jasperreports.engine.data.JRMapCollectionDataSource;

import java.io.File;
import java.io.InputStream;
import java.io.OutputStream;
import java.sql.Connection;
import java.util.List;
import java.util.Map;

public class ReporteUtil {

    public static final String CARPETA_COMPROBANTES = "C:/comprobantes_colegio/";

    // 1. Envía el PDF al navegador (Reportes normales con BD)
    public static void generarPDF(HttpServletResponse response, String jrxmlFile,
                                  Map<String, Object> parametros, String nombreArchivo) throws Exception {

        InputStream jrxmlStream = ReporteUtil.class.getResourceAsStream("/" + jrxmlFile);
        if (jrxmlStream == null) {
            throw new Exception("El archivo " + jrxmlFile + " no se encontró en el classpath.");
        }

        Connection con = null;
        try {
            JasperReport jasperReport = JasperCompileManager.compileReport(jrxmlStream);
            con = ConexionBD.getConexion();
            JasperPrint jasperPrint = JasperFillManager.fillReport(jasperReport, parametros, con);

            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "inline; filename=\"" + nombreArchivo + "\"");
            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);

            try (OutputStream out = response.getOutputStream()) {
                JasperExportManager.exportReportToPdfStream(jasperPrint, out);
                out.flush();
            }

        } finally {
            if (jrxmlStream != null) {
                try { jrxmlStream.close(); } catch (Exception ignored) {}
            }
            if (con != null) {
                try { con.close(); } catch (Exception ignored) {}
            }
        }
    }

    // 2. Genera el PDF y lo guarda en disco (Comprobantes)
    public static String generarPDFEnDisco(String jrxmlFile, Map<String, Object> parametros) throws Exception {
        
        InputStream jrxmlStream = ReporteUtil.class.getResourceAsStream("/" + jrxmlFile);
        if (jrxmlStream == null) {
            throw new Exception("El archivo " + jrxmlFile + " no se encontró en el classpath.");
        }

        try {
            JasperReport jasperReport = JasperCompileManager.compileReport(jrxmlStream);
            JasperPrint jasperPrint = JasperFillManager.fillReport(jasperReport, parametros, new JREmptyDataSource());

            File carpeta = new File(CARPETA_COMPROBANTES);
            if (!carpeta.exists()) {
                carpeta.mkdirs();
            }

            String nombreArchivo = "Comprobante_" + System.currentTimeMillis() + ".pdf";
            String rutaCompleta = CARPETA_COMPROBANTES + nombreArchivo;

            JasperExportManager.exportReportToPdfFile(jasperPrint, rutaCompleta);

            return nombreArchivo;

        } finally {
            if (jrxmlStream != null) {
                try { jrxmlStream.close(); } catch (Exception ignored) {}
            }
        }
    }

    // 3. Genera el PDF a partir de una lista en memoria (Libreta de Notas)
    public static void generarPDFConLista(HttpServletResponse response, String jrxmlFile,
                                          Map<String, Object> parametros, List<Object[]> listaDatos, String nombreArchivo) throws Exception {
        
        InputStream jrxmlStream = ReporteUtil.class.getResourceAsStream("/" + jrxmlFile);
        if (jrxmlStream == null) {
            throw new Exception("El archivo " + jrxmlFile + " no se encontró en el classpath.");
        }

        try {
            JasperReport jasperReport = JasperCompileManager.compileReport(jrxmlStream);
            
            java.util.List<java.util.Map<String,?>> dataSource = new java.util.ArrayList<>();
            for (Object[] fila : listaDatos) {
                java.util.Map<String,Object> map = new java.util.HashMap<>();
                map.put("curso", fila[0]);
                map.put("bimestre", fila[1]);
                map.put("nota", fila[2]);
                dataSource.add(map);
            }
            JRMapCollectionDataSource ds = new JRMapCollectionDataSource(dataSource);

            JasperPrint jasperPrint = JasperFillManager.fillReport(jasperReport, parametros, ds);

            response.setContentType("application/pdf");
            response.setHeader("Content-Disposition", "inline; filename=\"" + nombreArchivo + "\"");
            
            try (OutputStream out = response.getOutputStream()) {
                JasperExportManager.exportReportToPdfStream(jasperPrint, out);
                out.flush();
            }
        } finally {
            if (jrxmlStream != null) {
                try { jrxmlStream.close(); } catch (Exception ignored) {}
            }
        }
    }
}