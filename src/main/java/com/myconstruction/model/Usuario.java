package com.myconstruction.model;

public class Usuario {

    private int id;
    private String username;
    private String password;
    private String nombre;
    private String email;

    public Usuario(int id, String username, String password, String nombre, String email) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.nombre = nombre;
        this.email = email;
    }

    public String getNombre() {
        return nombre;
    }

    public String getUsername() {
        return username;
    }

    public String getEmail() {
        return email;
    }

    public int getId() {
        return id;
    }
}
