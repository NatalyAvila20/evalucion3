package com.myconstruction.config;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConnectionDB {

    private static final String URL = "jdbc:mysql://localhost:3306/myconstructiondb?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "root123";

    public static Connection getConnection() {
        Connection conn = null;
        try {
            // Cargar el driver (opcional en versiones modernas)
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // Realizar la conexión
            conn = DriverManager.getConnection(URL, USER, PASS);
            System.out.println("✔ Conexión a MySQL exitosa!");
        } catch (Exception e) {
            System.out.println("❌ Error de conexión a MySQL: " + e.getMessage());
        }
        return conn;
    }
}
