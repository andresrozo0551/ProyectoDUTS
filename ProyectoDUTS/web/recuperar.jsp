<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Recuperar - DUTS</title>
        <style>
            body{
                font-family:Arial;
                margin:0;
                min-height:100vh;
                display:flex;
                align-items:center;
                justify-content:center;
                background:url('img/fondo.jpg.jpeg') center/cover no-repeat, #132F20
            }
            .card{
                background:white;
                width:400px;
                padding:35px;
                border-radius:16px;
                box-shadow:0 10px 30px rgba(0,0,0,0.3);
                text-align:center
            }
            .logo{
                width:70px;
                height:70px;
                background:#132F20;
                color:white;
                border-radius:50%;
                display:flex;
                align-items:center;
                justify-content:center;
                font-size:36px;
                font-weight:bold;
                margin:0 auto 10px
            }
            input{
                width:100%;
                padding:13px;
                margin:8px 0;
                border:1px solid #ccc;
                border-radius:8px;
                box-sizing:border-box;
                font-size:14px
            }
            .btn{
                background:#132F20;
                color:white;
                padding:14px;
                width:100%;
                border:none;
                border-radius:8px;
                font-weight:bold;
                cursor:pointer;
                font-size:15px
            }
            a{
                color:#132F20;
                font-weight:bold
            }
        </style></head>
    <body>
        <div class="card">
            <div class="logo">D</div>
            <h2 style="color:#132F20;margin:5px 0">Recuperar contraseña</h2>
            <p style="color:#666;font-size:14px">Ingresa tu correo UTS y tu nueva contraseña</p>
            <form action="RecuperarServlet" method="post">
                <input type="email" name="correo" placeholder="Tu correo UTS" required>
                <input type="password" name="nueva" placeholder="Nueva contraseña" required>
                <button class="btn">Cambiar contraseña</button>
            </form>
            <% if (request.getParameter("ok") != null) { %><p style="color:green"><b>✅ Contraseña cambiada. Ya puedes entrar.</b></p><% } %>
            <% if (request.getParameter("error") != null) { %><p style="color:red"><b>❌ Ese correo no existe.</b></p><% }%>
            <p><a href="login.html">Volver al login</a></p>
        </div>
    </body></html>