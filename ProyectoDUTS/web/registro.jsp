<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro - DUTS UTS</title>
    <style>
        body{font-family:Arial; background:#E6F2EA; margin:0; padding:0}
        .header{background:#006633; color:white; padding:20px; text-align:center}
        .header h1{margin:0; font-size:28px}
        .header p{margin:5px 0 0; font-size:14px}
        .card{background:white; width:420px; margin:30px auto; padding:30px; border-radius:12px; box-shadow:0 4px 12px rgba(0,0,0,0.1)}
        .card h2{color:#006633; text-align:center; font-size:22px}
        input{width:100%; padding:12px; margin:8px 0; border:1px solid #ccc; border-radius:8px; box-sizing:border-box; font-size:15px}
        .btn{background:#006633; color:white; border:none; padding:13px; width:100%; border-radius:8px; font-size:16px; cursor:pointer; font-weight:bold}
        .btn:hover{background:#004d26}
        .link{text-align:center; margin-top:15px; font-size:14px}
        .link a{color:#006633; font-weight:bold}
        .footer{background:#006633; color:white; text-align:center; padding:12px; font-size:13px; margin-top:40px}
    </style>
</head>
<body>
    <div class="header">
        <h1>UNIDADES TECNOLÓGICAS DE SANTANDER</h1>
        <p>Plataforma Financiera Digital DUTS</p>
    </div>

    <div class="card">
        <h2>Crear cuenta</h2>
        <form action="RegistroServlet" method="post">
            <input type="text" name="nombre" placeholder="Nombre completo" required>
            <input type="email" name="correo" placeholder="Correo institucional" required>
            <input type="text" name="programa" placeholder="Programa académico Ej: Tecnología en Desarrollo de Sistemas" required>
            <input type="password" name="clave" placeholder="Contraseña" required>
            <button class="btn" type="submit">Registrarme</button>
        </form>
        <div class="link">¿Ya tienes cuenta? <a href="login.html">Iniciar sesión</a></div>
    </div>

    <div class="footer">© 2026 UTS - Bucaramanga, Santander | Proyecto DUTS</div>
</body>
</html>