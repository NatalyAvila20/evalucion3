package com.myconstruction.model;

import java.sql.*;
import com.myconstruction.config.ConnectionDB;

public class UserDAO {

    public Usuario autenticar(String username, String password) {

        Usuario usuario = null;
        String sql = "SELECT * FROM usuarios WHERE username = ? AND password_hash = ?";

        try (Connection conn = ConnectionDB.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, username);
            stmt.setString(2, password);

            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                usuario = new Usuario(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("password_hash"),
                    rs.getString("nombre"),
                    rs.getString("email")
                );
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return usuario;
    }
}
