<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Inicio - Mi App JSP</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background-color: #f8c8d4;
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card {
            background-color: #f8c8d4;
            border-radius: 28px;
            width: 420px;
            padding: 50px 40px 40px;
            text-align: center;
            box-shadow: 0 8px 32px rgba(200, 80, 120, 0.15);
        }

        /* Avatar circular */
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

        h1 {
            color: #b05070;
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 6px;
        }

        p {
            color: #d4849a;
            font-size: 13px;
            margin-bottom: 28px;
        }

        .btn {
            display: block;
            width: 100%;
            padding: 13px;
            margin-bottom: 12px;
            border: none;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            transition: transform 0.15s, box-shadow 0.15s;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 14px rgba(200,80,120,0.25);
        }

        .btn-login {
            background-color: #ffffff;
            color: #c0607a;
        }

        .btn-register {
            background-color: #e8829a;
            color: #ffffff;
        }
    </style>
</head>
<body>
    <div class="card">
        <!-- Avatar -->
        <div class="avatar">
            <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                <path d="M12 12c2.7 0 4.8-2.1 4.8-4.8S14.7 2.4 12 2.4 7.2 4.5 7.2 7.2 9.3 12 12 12zm0 2.4c-3.2 0-9.6 1.6-9.6 4.8v2.4h19.2v-2.4c0-3.2-6.4-4.8-9.6-4.8z"/>
            </svg>
        </div>

        <h1>Bienvenido/a</h1>
        <p>Selecciona una opción para continuar</p>

        <a href="login.jsp"    class="btn btn-login">Iniciar Sesión</a>
        <a href="registro.jsp" class="btn btn-register">Crear Cuenta</a>
    </div>
</body>
</html>
