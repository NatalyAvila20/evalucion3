<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.myconstruction.model.Usuario" %>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");

    // Si no hay sesión, redirige al login
    if (usuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Bienvenida - MyConstruction</title>
    <style>
        body { font-family: Arial; background: #f0f0f0; }
        .box {
            width: 500px;
            margin: 120px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 12px #888;
            text-align: center;
        }
        h2 { color: #004aad; }
        a.button {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 20px;
            background: #004aad;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }
        a.button:hover {
            background: #00357a;
        }
    </style>
</head>
<body>

<div class="box">

    <h2>¡Bienvenido(a) <%= usuario.getNombre() %>! 👷‍♂️</h2>

    <p>Has ingresado correctamente al sistema de <b>MyConstruction</b>.</p>

    <p>Puedes continuar hacia el panel principal del sistema.</p>

    <a href="dashboard.jsp" class="button">Ir al Panel Principal</a>

</div>

</body>
</html>
