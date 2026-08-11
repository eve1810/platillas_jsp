<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>
<%
    // ── Datos del formulario ──────────────────────────────────────────
    String nombre   = request.getParameter("nombre");
    String email    = request.getParameter("email");
    String password = request.getParameter("password");
    String rol      = request.getParameter("rol");

    // ── Lista de roles disponibles (bucle for-each en HTML) ───────────
    ArrayList<String> roles = new ArrayList<>();
    roles.add("Estudiante");
    roles.add("Profesor");
    roles.add("Administrador");
    roles.add("Invitado");

    // ── Validaciones con condiciones ──────────────────────────────────
    ArrayList<String> errores = new ArrayList<>();
    boolean registroExitoso   = false;

    if (nombre != null) {   // el formulario fue enviado
        if (nombre.trim().isEmpty())
            errores.add("El nombre no puede estar vacío.");

        if (email == null || !email.contains("@"))
            errores.add("El correo electrónico no es válido.");

        if (password == null || password.length() < 6)
            errores.add("La contraseña debe tener al menos 6 caracteres.");

        if (rol == null || rol.isEmpty())
            errores.add("Debes seleccionar un rol.");

        // Si no hay errores → registro exitoso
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
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 15px;
        }
        .card {
            background: white;
            padding: 40px 35px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            width: 420px;
        }
        h2 { color: #764ba2; text-align: center; margin-bottom: 8px; }
        .subtitulo { text-align: center; color: #888; font-size: 13px; margin-bottom: 25px; }

        label  { display: block; font-size: 13px; color: #555; margin-bottom: 5px; font-weight: bold; }
        input, select {
            width: 100%; padding: 10px 12px;
            border: 1px solid #ddd; border-radius: 8px;
            font-size: 14px; margin-bottom: 18px;
            outline: none; transition: border 0.2s;
        }
        input:focus, select:focus { border-color: #764ba2; }

        .btn-submit {
            width: 100%; padding: 12px;
            background: #764ba2; color: white;
            border: none; border-radius: 8px;
            font-size: 16px; font-weight: bold;
            cursor: pointer; transition: background 0.2s;
        }
        .btn-submit:hover { background: #5a3680; }

        /* Mensajes de error */
        .errores {
            background: #fff0f0; border: 1px solid #ffcccc;
            border-radius: 8px; padding: 12px 15px; margin-bottom: 18px;
        }
        .errores p  { color: #c0392b; font-size: 13px; font-weight: bold; margin-bottom: 6px; }
        .errores ul { padding-left: 18px; }
        .errores li { color: #c0392b; font-size: 13px; margin-bottom: 4px; }

        /* Mensaje de éxito */
        .exito {
            background: #f0fff4; border: 1px solid #b2dfdb;
            border-radius: 8px; padding: 20px; text-align: center;
        }
        .exito h3 { color: #2e7d32; margin-bottom: 8px; }
        .exito p  { color: #555; font-size: 14px; }

        .link-login { text-align: center; margin-top: 18px; font-size: 13px; color: #888; }
        .link-login a { color: #764ba2; text-decoration: none; font-weight: bold; }

        /* Indicador de fortaleza */
        .fortaleza { font-size: 12px; margin-top: -14px; margin-bottom: 14px; }
    </style>
</head>
<body>
<div class="card">
    <h2>Crear Cuenta</h2>
    <p class="subtitulo">Completa el formulario para registrarte</p>

    <%-- ══ CONDICIÓN: mostrar éxito o formulario ══ --%>
    <% if (registroExitoso) { %>

        <div class="exito">
            <h3>✅ ¡Registro exitoso!</h3>
            <p>Bienvenido/a, <strong><%= nombre %></strong>.</p>
            <p>Rol asignado: <strong><%= rol %></strong></p>
            <p>Correo registrado: <strong><%= email %></strong></p>
        </div>
        <div class="link-login">
            <a href="login.jsp">Ir a Iniciar Sesión</a>
        </div>

    <% } else { %>

        <%-- ══ CONDICIÓN: mostrar errores si existen ══ --%>
        <% if (!errores.isEmpty()) { %>
        <div class="errores">
            <p>⚠ Por favor corrige los siguientes errores:</p>
            <ul>
                <%-- ══ BUCLE: iterar la lista de errores ══ --%>
                <% for (String error : errores) { %>
                    <li><%= error %></li>
                <% } %>
            </ul>
        </div>
        <% } %>

        <form method="post" action="registro.jsp">

            <label for="nombre">Nombre completo</label>
            <input type="text" id="nombre" name="nombre"
                   placeholder="Ej: Ana García"
                   value="<%= (nombre != null) ? nombre : "" %>">

            <label for="email">Correo electrónico</label>
            <input type="email" id="email" name="email"
                   placeholder="correo@ejemplo.com"
                   value="<%= (email != null) ? email : "" %>">

            <label for="password">Contraseña</label>
            <input type="password" id="password" name="password"
                   placeholder="Mínimo 6 caracteres">

            <%-- ══ CONDICIÓN: indicador de fortaleza de contraseña ══ --%>
            <% if (password != null && !password.isEmpty()) {
                   if (password.length() < 6) { %>
                       <p class="fortaleza" style="color:#e74c3c;">🔴 Contraseña débil</p>
            <%     } else if (password.length() < 10) { %>
                       <p class="fortaleza" style="color:#f39c12;">🟡 Contraseña media</p>
            <%     } else { %>
                       <p class="fortaleza" style="color:#27ae60;">🟢 Contraseña fuerte</p>
            <%     }
               } %>

            <label for="rol">Rol</label>
            <select id="rol" name="rol">
                <option value="">-- Selecciona un rol --</option>
                <%-- ══ BUCLE: generar opciones de roles ══ --%>
                <% for (String r : roles) { %>
                    <option value="<%= r %>"
                        <%= (r.equals(rol)) ? "selected" : "" %>>
                        <%= r %>
                    </option>
                <% } %>
            </select>

            <button type="submit" class="btn-submit">Registrarse</button>
        </form>

        <div class="link-login">
            ¿Ya tienes cuenta? <a href="login.jsp">Inicia sesión</a>
        </div>

    <% } %>
</div>
</body>
</html>
