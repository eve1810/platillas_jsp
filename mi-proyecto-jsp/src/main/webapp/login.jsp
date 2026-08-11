<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.HashMap, java.util.Map, java.util.ArrayList" %>
<%
    String[][] usuariosData = {
        {"admin@app.com",      "admin123", "Administrador"},
        {"profesor@app.com",   "prof456",  "Profesor"},
        {"estudiante@app.com", "est789",   "Estudiante"}
    };

    Map<String, String[]> usuarios = new HashMap<>();
    for (String[] u : usuariosData) {
        usuarios.put(u[0], new String[]{u[1], u[2]});
    }

    String emailLogin = request.getParameter("email");
    String passLogin  = request.getParameter("password");

    ArrayList<String> errores = new ArrayList<>();
    boolean loginExitoso = false;
    String  usuarioRol   = "";

    Integer intentos = (Integer) session.getAttribute("intentos");
    if (intentos == null) intentos = 0;

    if (emailLogin != null) {
        if (intentos >= 3) {
            errores.add("Demasiados intentos fallidos.");
        } else {
            if (emailLogin.trim().isEmpty())
                errores.add("El correo es obligatorio.");
            if (passLogin == null || passLogin.isEmpty())
                errores.add("La contraseña es obligatoria.");

            if (errores.isEmpty()) {
                if (usuarios.containsKey(emailLogin)) {
                    String[] datos = usuarios.get(emailLogin);
                    if (datos[0].equals(passLogin)) {
                        loginExitoso = true;
                        usuarioRol   = datos[1];
                        session.setAttribute("intentos", 0);
                    } else {
                        intentos++;
                        session.setAttribute("intentos", intentos);
                        errores.add("Contraseña incorrecta. Intento " + intentos + " de 3.");
                    }
                } else {
                    errores.add("El correo no está registrado.");
                }
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Iniciar Sesión</title>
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

        /* Inputs */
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

        input:focus {
            box-shadow: 0 0 0 2px #e8829a;
        }

        /* Botón con flecha */
        .btn-row {
            display: flex;
            gap: 10px;
            margin-top: 6px;
        }

        .btn-row input {
            flex: 1;
        }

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

        .btn-arrow:disabled {
            background-color: #e8b0bc;
            cursor: not-allowed;
            transform: none;
        }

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

        /* Intentos */
        .intentos-dots {
            display: flex;
            justify-content: center;
            gap: 6px;
            margin: 10px 0 4px;
        }
        .dot {
            width: 8px; height: 8px;
            border-radius: 50%;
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

        /* Demo usuarios */
        .demo {
            background: rgba(255,255,255,0.4);
            border-radius: 12px;
            padding: 12px 14px;
            margin-bottom: 18px;
            text-align: left;
        }
        .demo p { color: #b05070; font-size: 11px; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 8px; }
        .demo table { width: 100%; border-collapse: collapse; }
        .demo td { font-size: 12px; color: #c07080; padding: 3px 4px; }

        /* Links */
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

        .sign-in-options {
            margin-top: 16px;
            font-size: 12px;
            color: #d4849a;
        }
    </style>
</head>
<body>
<div class="card">

    <% if (loginExitoso) { %>

        <div class="avatar">
            <svg viewBox="0 0 24 24"><path d="M12 12c2.7 0 4.8-2.1 4.8-4.8S14.7 2.4 12 2.4 7.2 4.5 7.2 7.2 9.3 12 12 12zm0 2.4c-3.2 0-9.6 1.6-9.6 4.8v2.4h19.2v-2.4c0-3.2-6.4-4.8-9.6-4.8z"/></svg>
        </div>

        <div class="exito">
            <h3>¡Bienvenido/a, <%= emailLogin %>!</h3>
        </div>

        <div class="link-pie">
            <a href="index.jsp">← Volver al inicio</a>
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
        <form method="post" action="login.jsp">
            <div class="campo">
                <input type="email" name="email" placeholder="Correo electrónico"
                       value="<%= (emailLogin != null) ? emailLogin : "" %>"
                       <%= (intentos >= 3) ? "disabled" : "" %>>
            </div>

            <div class="campo">
                <div class="btn-row">
                    <input type="password" name="password" placeholder="Contraseña"
                           <%= (intentos >= 3) ? "disabled" : "" %>>
                    <button type="submit" class="btn-arrow" <%= (intentos >= 3) ? "disabled" : "" %>>
                        <svg viewBox="0 0 24 24"><path d="M12 4l-1.41 1.41L16.17 11H4v2h12.17l-5.58 5.59L12 20l8-8-8-8z"/></svg>
                    </button>
                </div>
            </div>

            <!-- Puntos de intentos -->
            <% if (intentos > 0) { %>
            <div class="intentos-dots">
                <% for (int i = 0; i < 3; i++) { %>
                    <div class="dot" style="background: <%= (i < intentos) ? "#e8829a" : "rgba(232,130,154,0.25)" %>;"></div>
                <% } %>
            </div>
            <% } %>
        </form>

        <div class="sign-in-options">Otras opciones</div>

        <div class="link-pie">
            ¿No tienes cuenta? <a href="registro.jsp">Regístrate</a>
        </div>

    <% } %>
</div>
</body>
</html>
