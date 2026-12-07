package com.escuela.util;

import com.escuela.modelo.Alumno;
import com.lowagie.text.*;
import com.lowagie.text.pdf.PdfWriter;
import com.lowagie.text.pdf.PdfPTable; // 🚨 IMPORTANTE: Faltaba esta importación
import java.io.File;
import java.io.FileOutputStream;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.util.Date;

public class PDFGenerator {

    // Ruta donde se guardarán los PDFs (puedes cambiarla según tu servidor)
    public static final String CARPETA_COMPROBANTES = "C:/comprobantes_colegio/";

    public static String generarComprobante(Alumno alumno, int mes, BigDecimal monto, boolean anulado) {
        String estado = anulado ? "ANULADO" : "PAGADO";
        String nombreArchivo = "Comprobante_" + alumno.getDni() + "_" + mes + "_" + System.currentTimeMillis() + ".pdf";
        String rutaCompleta = CARPETA_COMPROBANTES + nombreArchivo;

        // Crear la carpeta si no existe
        File carpeta = new File(CARPETA_COMPROBANTES);
        if (!carpeta.exists()) {
            carpeta.mkdirs();
        }

        Document document = new Document();
        try {
            PdfWriter.getInstance(document, new FileOutputStream(rutaCompleta));
            document.open();

            // Título
            Font fontTitulo = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 18);
            Paragraph titulo = new Paragraph("INSTITUCIÓN EDUCATIVA \"EL SABER\"", fontTitulo);
            titulo.setAlignment(Element.ALIGN_CENTER);
            document.add(titulo);

            Paragraph subtitulo = new Paragraph("RUC: 20123456789 | Av. Principal 123\n\n", FontFactory.getFont(FontFactory.HELVETICA, 10));
            subtitulo.setAlignment(Element.ALIGN_CENTER);
            document.add(subtitulo);

            Font fontEstado = FontFactory.getFont(FontFactory.HELVETICA_BOLD, 14, anulado ? java.awt.Color.RED : java.awt.Color.GREEN);
            Paragraph estadoPag = new Paragraph(estado, fontEstado);
            estadoPag.setAlignment(Element.ALIGN_CENTER);
            document.add(estadoPag);

            document.add(new Paragraph("\n"));

            // Datos del alumno
            document.add(new Paragraph("Alumno: " + alumno.getNombres() + " " + alumno.getApellidos()));
            document.add(new Paragraph("DNI: " + alumno.getDni()));
            document.add(new Paragraph("Nivel: " + alumno.getNivel() + " - " + alumno.getGrado() + "° " + alumno.getSeccion()));
            document.add(new Paragraph("Fecha: " + new SimpleDateFormat("dd/MM/yyyy HH:mm:ss").format(new Date())));
            document.add(new Paragraph("\n"));

            // Tabla de pago
            PdfPTable table = new PdfPTable(3);
            table.setWidthPercentage(100);
            table.addCell("Concepto");
            table.addCell("Mes");
            table.addCell("Monto");

            table.addCell("Pensión Escolar");
            table.addCell(obtenerNombreMes(mes));
            table.addCell("S/ " + monto.toString());

            document.add(table);
            document.add(new Paragraph("\n\nGracias por su puntualidad."));

            document.close();
            return nombreArchivo; // Retornamos el nombre del archivo para usarlo en el JSP

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    private static String obtenerNombreMes(int mes) {
        String[] meses = {"", "Enero", "Febrero", "Marzo", "Abril", "Mayo", "Junio", "Julio", "Agosto", "Septiembre", "Octubre", "Noviembre", "Diciembre"};
        return (mes >= 1 && mes <= 12) ? meses[mes] : String.valueOf(mes);
    }
}