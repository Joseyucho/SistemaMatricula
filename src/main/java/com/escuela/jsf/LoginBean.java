package com.escuela.jsf;

import com.escuela.dao.UsuarioDAO;
import com.escuela.modelo.Usuario;
import jakarta.enterprise.context.SessionScoped;
import jakarta.faces.application.FacesMessage;
import jakarta.faces.context.FacesContext;
import jakarta.inject.Named;

import java.io.Serializable;

@Named("loginBean")
@SessionScoped
public class LoginBean implements Serializable {

    private String usuario;
    private String clave;
    private Usuario logueado;

    private final UsuarioDAO dao = new UsuarioDAO();

    public String ingresar() {
        // 🚨 Aquí se usa el método validar() que acabamos de recuperar
        Usuario u = dao.validar(usuario, clave);
        
        if (u == null) {
            FacesContext.getCurrentInstance().addMessage(null,
                    new FacesMessage(FacesMessage.SEVERITY_ERROR, "Credenciales incorrectas o usuario desactivado", null));
            return null;
        }
        
        logueado = u;
        return "dashboard?faces-redirect=true";
    }

    // Getters y Setters
    public String getUsuario() { return usuario; }
    public void setUsuario(String usuario) { this.usuario = usuario; }

    public String getClave() { return clave; }
    public void setClave(String clave) { this.clave = clave; }

    public Usuario getLogueado() { return logueado; }
    public void setLogueado(Usuario logueado) { this.logueado = logueado; }
}