<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%
    String nombre    = request.getParameter("nombre");
    String email     = request.getParameter("email");
    String password  = request.getParameter("password");
    String confirmar = request.getParameter("confirmar");

    ArrayList<String> errores = new ArrayList<>();
    boolean registroExitoso   = false;

    if (nombre != null) {
        if (nombre.trim().isEmpty())
            errores.add("El nombre no puede estar vacío.");
        if (email == null || !email.contains("@"))
            errores.add("El correo electrónico no es válido.");
        if (password == null || password.length() < 6)
            errores.add("La contraseña debe tener al menos 6 caracteres.");
        if (confirmar == null || !confirmar.equals(password))
            errores.add("Las contraseñas no coinciden.");
        if (errores.isEmpty())
            registroExitoso = true;
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Registro</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f8c8d4;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 15px;
        }

        .card {
            background-color: #f8c8d4;
            border-radius: 28px;
            width: 420px;
            padding: 50px 40px 40px;
            text-align: center;
            box-shadow: 0 8px 32px rgba(200, 80, 120, 0.15);
        }

        .avatar {
            width: 90px;
            height: 90px;
            background-color: #e8829a;
            border-radius: 50%;
            margin: 0 auto 32px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .avatar svg {
            width: 54px;
            height: 54px;
            fill: #f8c8d4;
        }

        .campo { margin-bottom: 14px; text-align: left; }

        input {
            width: 100%;
            padding: 13px 16px;
            background: #ffffff;
            border: none;
            border-radius: 12px;
            font-size: 14px;
            color: #b05070;
            outline: none;
            transition: box-shadow 0.2s;
        }

        input::placeholder { color: #d4a0b0; }
        input:focus { box-shadow: 0 0 0 2px #e8829a; }

        /* Fila contraseña + botón */
        .btn-row {
            display: flex;
            gap: 10px;
        }

        .btn-row input { flex: 1; }

        .btn-arrow {
            width: 48px;
            height: 48px;
            min-width: 48px;
            background-color: #e8829a;
            border: none;
            border-radius: 12px;
            cursor: pointer;
            display: flex;
            justify-content: center;
            align-items: center;
            transition: background 0.2s, transform 0.15s;
        }

        .btn-arrow:hover {
            background-color: #d4607a;
            transform: translateX(2px);
        }

        .btn-arrow svg {
            width: 22px;
            height: 22px;
            fill: white;
        }

        /* Barra fortaleza */
        .fortaleza-wrap { margin-top: 8px; }
        .barra-bg {
            height: 4px;
            background: rgba(255,255,255,0.5);
            border-radius: 4px;
            overflow: hidden;
        }
        .barra-fill { height: 100%; border-radius: 4px; transition: width 0.3s; }
        .fortaleza-txt { font-size: 11px; margin-top: 4px; }

        /* Errores */
        .errores {
            background: rgba(255,255,255,0.6);
            border-radius: 12px;
            padding: 10px 14px;
            margin-bottom: 14px;
            text-align: left;
        }
        .errores li {
            color: #c0405a;
            font-size: 13px;
            list-style: none;
            margin-bottom: 3px;
        }

        /* Éxito */
        .exito {
            background: rgba(255,255,255,0.55);
            border-radius: 16px;
            padding: 28px 20px;
            margin-bottom: 20px;
        }
        .exito h3 { color: #b05070; font-size: 18px; margin-bottom: 10px; }
        .exito p  { color: #c0708a; font-size: 14px; margin-bottom: 5px; }
        .exito strong { color: #903050; }

        .link-pie {
            margin-top: 20px;
            font-size: 13px;
            color: #d4849a;
        }
        .link-pie a {
            color: #b05070;
            text-decoration: none;
            font-weight: 600;
        }
        .link-pie a:hover { text-decoration: underline; }
    </style>
</head>
<body>
<div class="card">

    <% if (registroExitoso) { %>

        <div class="avatar">
            <svg viewBox="0 0 24 24"><path d="M12 12c2.7 0 4.8-2.1 4.8-4.8S14.7 2.4 12 2.4 7.2 4.5 7.2 7.2 9.3 12 12 12zm0 2.4c-3.2 0-9.6 1.6-9.6 4.8v2.4h19.2v-2.4c0-3.2-6.4-4.8-9.6-4.8z"/></svg>
        </div>

        <div class="exito">
            <h3>¡Bienvenido/a, <%= nombre %>!</h3>
        </div>

        <div class="link-pie">
            <a href="login.jsp">→ Ir a Iniciar Sesión</a>
        </div>

    <% } else { %>

        <!-- Avatar -->
        <div class="avatar">
            <svg viewBox="0 0 24 24"><path d="M12 12c2.7 0 4.8-2.1 4.8-4.8S14.7 2.4 12 2.4 7.2 4.5 7.2 7.2 9.3 12 12 12zm0 2.4c-3.2 0-9.6 1.6-9.6 4.8v2.4h19.2v-2.4c0-3.2-6.4-4.8-9.6-4.8z"/></svg>
        </div>

        <!-- Errores -->
        <% if (!errores.isEmpty()) { %>
        <div class="errores">
            <% for (String error : errores) { %>
                <li>› <%= error %></li>
            <% } %>
        </div>
        <% } %>

        <!-- Formulario -->
        <form method="post" action="registro.jsp">

            <div class="campo">
                <input type="text" name="nombre" placeholder="Nombre completo"
                       value="<%= (nombre != null) ? nombre : "" %>">
            </div>

            <div class="campo">
                <input type="email" name="email" placeholder="Correo electrónico"
                       value="<%= (email != null) ? email : "" %>">
            </div>

            <div class="campo">
                <input type="password" name="password" placeholder="Contraseña (mín. 6 caracteres)">
                <%-- Indicador de fortaleza --%>
                <% if (password != null && !password.isEmpty()) {
                    int len = password.length();
                    String color, texto, ancho;
                    if (len < 6)       { color = "#e8829a"; texto = "Débil";  ancho = "30%"; }
                    else if (len < 10) { color = "#d4607a"; texto = "Media";  ancho = "65%"; }
                    else               { color = "#b03060"; texto = "Fuerte"; ancho = "100%"; }
                %>
                <div class="fortaleza-wrap">
                    <div class="barra-bg">
                        <div class="barra-fill" style="width:<%= ancho %>; background:<%= color %>;"></div>
                    </div>
                    <p class="fortaleza-txt" style="color:<%= color %>;">Contraseña <%= texto %></p>
                </div>
                <% } %>
            </div>

            <div class="campo">
                <div class="btn-row">
                    <input type="password" name="confirmar" placeholder="Confirmar contraseña">
                    <button type="submit" class="btn-arrow">
                        <svg viewBox="0 0 24 24"><path d="M12 4l-1.41 1.41L16.17 11H4v2h12.17l-5.58 5.59L12 20l8-8-8-8z"/></svg>
                    </button>
                </div>
            </div>

        </form>

        <div class="link-pie">
            ¿Ya tienes cuenta? <a href="login.jsp">Inicia sesión</a>
        </div>

    <% } %>
</div>
</body>
</html>
