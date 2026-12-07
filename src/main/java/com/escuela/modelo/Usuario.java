package com.escuela.modelo;

public class Usuario {
    private int id;
    private String usuario;
    private String clave;
    private String rol;
    private String nombres;
    private String apellidos;
    private String dni;
    private String telefono;
    private boolean activo;

    public Usuario() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getUsuario() { return usuario; }
    public void setUsuario(String usuario) { this.usuario = usuario; }

    public String getClave() { return clave; }
    public void setClave(String clave) { this.clave = clave; }

    public String getRol() { return rol; }
    public void setRol(String rol) { this.rol = rol; }

    public String getNombres() { return nombres; }
    public void setNombres(String nombres) { this.nombres = nombres; }

    public String getApellidos() { return apellidos; }
    public void setApellidos(String apellidos) { this.apellidos = apellidos; }

    public String getDni() { return dni; }
    public void setDni(String dni) { this.dni = dni; }

    public String getTelefono() { return telefono; }
    public void setTelefono(String telefono) { this.telefono = telefono; }

    public boolean isActivo() { return activo; }
    public void setActivo(boolean activo) { this.activo = activo; }

    // 🚨 SOLUCIÓN AL ERROR 500: 
    // Este método une nombres y apellidos para que los JSP puedan usar ${usuario.nombreCompleto}
    public String getNombreCompleto() {
        if (nombres == null && apellidos == null) return "";
        if (nombres == null) return apellidos;
        if (apellidos == null) return nombres;
        return nombres + " " + apellidos;
    }
}