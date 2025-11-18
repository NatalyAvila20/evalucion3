<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.myconstruction.model.Usuario" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Dashboard - MyConstruction</title>
    <style>
        body { font-family: Arial; background: #f0f0f0; }
        .box {
            width: 600px;
            margin: 80px auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 0 10px #888;
        }
        a.button {
            display: block;
            width: 200px;
            padding: 12px;
            text-align: center;
            background: #004aad;
            color: white;
            text-decoration: none;
            margin-top: 20px;
            border-radius: 6px;
        }
        a.button:hover { background: #00357a; }
    </style>
</head>
<body>

<div class="box">
    <h2>Bienvenido, <%= usuario.getNombre() %> 👷‍♂️</h2>

    <p>Has iniciado sesión correctamente en el sistema de <b>My Construction</b>.</p>

    <a class="button" href="logout">Cerrar sesión</a>
</div>

</body>
</html>
