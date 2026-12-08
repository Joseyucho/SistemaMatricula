package com.ritela.rest.dto;

public class NotaRequest {
    private int idAlumno;
    private int idCurso;
    private int idBimestre;
    private double nota;
    // Getters y Setters
    public int getIdAlumno() { return idAlumno; }
    public void setIdAlumno(int idAlumno) { this.idAlumno = idAlumno; }
    public int getIdCurso() { return idCurso; }
    public void setIdCurso(int idCurso) { this.idCurso = idCurso; }
    public int getIdBimestre() { return idBimestre; }
    public void setIdBimestre(int idBimestre) { this.idBimestre = idBimestre; }
    public double getNota() { return nota; }
    public void setNota(double nota) { this.nota = nota; }
}