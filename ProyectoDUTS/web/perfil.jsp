<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
    Integer id = (Integer) session.getAttribute("id");
    if(id==null){ response.sendRedirect("login.html"); return; }
    String nombre=(String)session.getAttribute("nombre");
    String correo=(String)session.getAttribute("correo");
    String programa=(String)session.getAttribute("programa");
    String saldo=(String)session.getAttribute("saldo");
%>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Mi Perfil - DUTS</title>
<style>
body{font-family:Arial;margin:0;background:#F4F7F5}
.header{background:#006633;color:white;padding:15px 30px;display:flex;justify-content:space-between;align-items:center}
.header a{color:white;text-decoration:none;margin-left:15px;font-weight:bold;font-size:14px}
.card{background:white;width:420px;margin:30px auto;padding:30px;border-radius:12px;box-shadow:0 2px 8px rgba(0,0,0,.1)}
input{width:100%;padding:12px;margin:8px 0;border:1px solid #ccc;border-radius:8px;box-sizing:border-box}
.btn{background:#006633;color:white;border:none;padding:13px;width:100%;border-radius:8px;font-weight:bold;cursor:pointer}
</style></head>
<body>
<div class="header"><h1>UTS | DUTS</h1><div><a href="dashboard.jsp">Inicio</a><a href="perfil.jsp">Mi Perfil</a><a href="duts.jsp">Mis DUTS</a><a href="eventos.jsp">Eventos</a><a href="LogoutServlet">Cerrar sesión</a></div></div>
<div class="card">
<h2 style="color:#006633;text-align:center">Mi Perfil</h2>
<p><b>Saldo actual:</b> $ <%=saldo%> DUTS</p>
<form action="PerfilServlet" method="post">
<input type="text" name="nombre" value="<%=nombre%>" required>
<input type="text" name="correo" value="<%=correo%>" readonly style="background:#eee">
<input type="text" name="programa" value="<%=programa%>" required>
<input type="password" name="clave" placeholder="Nueva contraseña (opcional)">
<button class="btn" type="submit">Guardar cambios</button>
</form>
<p style="text-align:center"><a href="dashboard.jsp">Volver al Dashboard</a></p>
</div></body></html>