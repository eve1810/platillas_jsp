<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.HashMap, java.util.Map, java.util.ArrayList" %>
<%
    // ── Usuarios simulados (bucle para construir el mapa) ─────────────
    // En un proyecto real estos vendrían de una base de datos
    String[][] usuariosData = {
        {"admin@app.com",     "admin123",  "Administrador"},
        {"profesor@app.com",  "prof456",   "Profesor"},
        {"estudiante@app.com","est789",    "Estudiante"}
    };

    Map<String, String[]> usuarios = new HashMap<>();
    for (String[] u : usuariosData) {          // BUCLE: cargar usuarios
        usuarios.put(u[0], new String[]{u[1], u[2]});
    }

    // ── Datos del formulario ──────────────────────────────────────────
    String emailLogin = request.getParameter("email");
    String passLogin  = request.getParameter("password");

    ArrayList<String> errores = new ArrayList<>();
    boolean loginExitoso = false;
    String  usuarioNombre = "";
    String  usuarioRol    = "";
    int     intentos      = 0;

    // Leer intentos desde sesión
    Integer intentosSesion = (Integer) session.getAttribute("intentos");
    if (intentosSesion != null) intentos = intentosSesion;

    if (emailLogin != null) {   // formulario enviado

        // CONDICIÓN: límite de intentos
        if (intentos >= 3) {
            errores.add("Demasiados intentos fallidos. Espera un momento.");
        } else {
            if (emailLogin.trim().isEmpty())
                errores.add("El correo es obligatorio.");

            if (passLogin == null || passLogin.isEmpty())
                errores.add("La contraseña es obligatoria.");

            if (errores.isEmpty()) {
                // CONDICIÓN: verificar credenciales
                if (usuarios.containsKey(emailLogin)) {
                    String[] datos = usuarios.get(emailLogin);
                    if (datos[0].equals(passLogin)) {
                        loginExitoso  = true;
                        usuarioRol    = datos[1];
                        session.setAttribute("intentos", 0);   // resetear intentos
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

        label { display: block; font-size: 13px; color: #555; margin-bottom: 5px; font-weight: bold; }
        input {
            width: 100%; padding: 10px 12px;
            border: 1px solid #ddd; border-radius: 8px;
            font-size: 14px; margin-bottom: 18px;
            outline: none; transition: border 0.2s;
        }
        input:focus { border-color: #764ba2; }

        .btn-submit {
            width: 100%; padding: 12px;
            background: #667eea; color: white;
            border: none; border-radius: 8px;
            font-size: 16px; font-weight: bold;
            cursor: pointer; transition: background 0.2s;
        }
        .btn-submit:hover { background: #4a5fc1; }
        .btn-submit:disabled { background: #ccc; cursor: not-allowed; }

        .errores {
            background: #fff0f0; border: 1px solid #ffcccc;
            border-radius: 8px; padding: 12px 15px; margin-bottom: 18px;
        }
        .errores p  { color: #c0392b; font-size: 13px; font-weight: bold; margin-bottom: 6px; }
        .errores li { color: #c0392b; font-size: 13px; margin-bottom: 4px; }

        .exito {
            background: #f0fff4; border: 1px solid #b2dfdb;
            border-radius: 8px; padding: 20px; text-align: center;
        }
        .exito h3 { color: #2e7d32; margin-bottom: 10px; }
        .exito p  { color: #555; font-size: 14px; margin-bottom: 6px; }

        /* Badge de rol */
        .badge {
            display: inline-block; padding: 4px 14px;
            border-radius: 20px; font-size: 13px; font-weight: bold;
            margin-top: 8px;
        }
        .badge-admin   { background: #ede7f6; color: #764ba2; }
        .badge-prof    { background: #e3f2fd; color: #1565c0; }
        .badge-est     { background: #e8f5e9; color: #2e7d32; }
        .badge-default { background: #f5f5f5; color: #555; }

        /* Usuarios de prueba */
        .usuarios-demo {
            background: #f9f9f9; border: 1px dashed #ccc;
            border-radius: 8px; padding: 12px; margin-bottom: 20px;
            font-size: 12px;
        }
        .usuarios-demo p { color: #764ba2; font-weight: bold; margin-bottom: 6px; }
        .usuarios-demo table { width: 100%; border-collapse: collapse; }
        .usuarios-demo td { padding: 3px 6px; color: #555; }
        .usuarios-demo tr:nth-child(even) td { background: #f0f0f0; }

        .link-registro { text-align: center; margin-top: 18px; font-size: 13px; color: #888; }
        .link-registro a { color: #764ba2; text-decoration: none; font-weight: bold; }
        .intentos-aviso { text-align: right; font-size: 12px; color: #e74c3c; margin-top: -12px; margin-bottom: 14px; }
    </style>
</head>
<body>
<div class="card">
    <h2>Iniciar Sesión</h2>
    <p class="subtitulo">Accede con tu cuenta</p>

    <%-- ══ CONDICIÓN: mostrar éxito o formulario ══ --%>
    <% if (loginExitoso) { %>

        <%-- Determinar clase del badge según rol ══ --%>
        <%
            String badgeClass = "badge-default";
            if      (usuarioRol.equals("Administrador")) badgeClass = "badge-admin";
            else if (usuarioRol.equals("Profesor"))      badgeClass = "badge-prof";
            else if (usuarioRol.equals("Estudiante"))    badgeClass = "badge-est";
        %>
        <div class="exito">
            <h3>✅ ¡Bienvenido/a!</h3>
            <p>Has iniciado sesión como:</p>
            <p><strong><%= emailLogin %></strong></p>
            <span class="badge <%= badgeClass %>"><%= usuarioRol %></span>
        </div>
        <div class="link-registro" style="margin-top:20px;">
            <a href="index.jsp">← Volver al inicio</a>
        </div>

    <% } else { %>

        <%-- ══ Tabla de usuarios de demo (BUCLE) ══ --%>
        <div class="usuarios-demo">
            <p>👤 Usuarios de prueba:</p>
            <table>
                <tr><td><strong>Correo</strong></td><td><strong>Contraseña</strong></td><td><strong>Rol</strong></td></tr>
                <% for (String[] u : usuariosData) { %>
                    <tr>
                        <td><%= u[0] %></td>
                        <td><%= u[1] %></td>
                        <td><%= u[2] %></td>
                    </tr>
                <% } %>
            </table>
        </div>

        <%-- ══ CONDICIÓN: mostrar errores ══ --%>
        <% if (!errores.isEmpty()) { %>
        <div class="errores">
            <p>⚠ Error al iniciar sesión:</p>
            <ul>
                <%-- ══ BUCLE: listar errores ══ --%>
                <% for (String error : errores) { %>
                    <li><%= error %></li>
                <% } %>
            </ul>
        </div>
        <% } %>

        <form method="post" action="login.jsp">

            <label for="email">Correo electrónico</label>
            <input type="email" id="email" name="email"
                   placeholder="correo@ejemplo.com"
                   value="<%= (emailLogin != null) ? emailLogin : "" %>"
                   <%= (intentos >= 3) ? "disabled" : "" %>>

            <label for="password">Contraseña</label>
            <input type="password" id="password" name="password"
                   placeholder="Tu contraseña"
                   <%= (intentos >= 3) ? "disabled" : "" %>>

            <%-- ══ CONDICIÓN: mostrar intentos restantes ══ --%>
            <% if (intentos > 0 && intentos < 3) { %>
                <p class="intentos-aviso">Intentos restantes: <%= 3 - intentos %></p>
            <% } %>

            <button type="submit" class="btn-submit"
                    <%= (intentos >= 3) ? "disabled" : "" %>>
                Iniciar Sesión
            </button>
        </form>

        <div class="link-registro">
            ¿No tienes cuenta? <a href="registro.jsp">Regístrate</a>
        </div>

    <% } %>
</div>
</body>
</html>
