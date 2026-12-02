<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
    Integer id = (Integer) session.getAttribute("id");
    if (id == null) { response.sendRedirect("login.html"); return; }
    String saldo = (String) session.getAttribute("saldo");
%>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Mis DUTS</title>
<style>
body{font-family:Arial;margin:0;background:#F4F7F5}
.header{background:#006633;color:white;padding:15px 30px;display:flex;justify-content:space-between;align-items:center}
.header a{color:white;text-decoration:none;margin-left:15px;font-weight:bold;font-size:14px}
.card{background:white;margin:20px 30px;padding:20px;border-radius:12px;box-shadow:0 2px 8px rgba(0,0,0,0.08)}
input{padding:12px;margin:6px 0;border:1px solid #ccc;border-radius:8px;width:100%;box-sizing:border-box}
.btn{background:#006633;color:white;padding:13px;border:none;border-radius:8px;font-weight:bold;width:100%;cursor:pointer}
table{width:100%;border-collapse:collapse;margin-top:10px}
th,td{padding:10px;border-bottom:1px solid #ddd;text-align:left;font-size:14px}
th{background:#006633;color:white}
.footer{background:#006633;color:white;text-align:center;padding:15px;font-size:13px;margin-top:20px}
</style></head>
<body>
<div class="header"><h1>UTS | DUTS</h1><div><a href="dashboard.jsp">Inicio</a><a href="perfil.jsp">Mi Perfil</a><a href="duts.jsp">Mis DUTS</a><a href="eventos.jsp">Eventos</a><a href="LogoutServlet">Cerrar sesión</a></div></div>

<div class="card">
<h2 style="color:#006633;margin:0">Tu saldo: $ <%=saldo%> DUTS</h2>
<p>Moneda digital para estudiantes UTS - Bucaramanga</p>
<form action="TransferirServlet" method="post">
<h3>Transferir DUTS</h3>
<input type="email" name="correo_destino" placeholder="Correo del compañero @uts.edu.co" required>
<input type="number" name="monto" placeholder="Monto Ej: 5000" required min="1">
<input type="text" name="descripcion" placeholder="Motivo Ej: Pago proyecto">
<button class="btn" type="submit">Transferir</button>
</form>
<% if (request.getParameter("ok") != null) { %><p style="color:green"><b>Transferencia exitosa</b></p><% } %>
<% if (request.getParameter("error") != null) { %><p style="color:red"><b>Error: saldo insuficiente o correo no existe</b></p><% } %>
</div>

<div class="card">
<h3 style="color:#006633">Promedio de DUTS ganados</h3>
<table><tr><th>Periodo</th><th>Promedio</th></tr>
<%
String[] rangos = {"7 DAY", "30 DAY", "180 DAY", "365 DAY"};
String[] nombres = {"Semanal", "Mensual", "Semestral", "Anual"};
try {
Connection con2 = conexion.Conexion.conectar();
for (int i = 0; i < 4; i++) {
PreparedStatement p = con2.prepareStatement("SELECT COALESCE(AVG(monto),0) AS prom FROM movimientos WHERE usuario_id=? AND fecha >= DATE_SUB(NOW(), INTERVAL " + rangos[i] + ") AND tipo IN ('GANADO','RECIBIDO')");
p.setInt(1, id);
ResultSet r = p.executeQuery();
r.next();
%>
<tr><td><%=nombres[i]%></td><td>$ <%=Math.round(r.getDouble("prom"))%> DUTS</td></tr>
<% } con2.close(); } catch (Exception e) { out.println(e.getMessage()); } %>
</table>
</div>

<div class="card">
<h3 style="color:#006633">Historial de movimientos</h3>
<table><tr><th>Tipo</th><th>Monto</th><th>Descripcion</th><th>Fecha</th></tr>
<%
try {
Connection con = conexion.Conexion.conectar();
PreparedStatement ps = con.prepareStatement("SELECT * FROM movimientos WHERE usuario_id=? ORDER BY fecha DESC LIMIT 20");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();
while (rs.next()) { %><tr><td><%=rs.getString("tipo")%></td><td>$ <%=rs.getInt("monto")%></td><td><%=rs.getString("descripcion")%></td><td><%=rs.getTimestamp("fecha")%></td></tr><% }
con.close();
} catch (Exception e) { out.println(e.getMessage()); }
%>
</table>
</div>

<div class="footer">2026 UTS - Unidades Tecnologicas de Santander | Proyecto DUTS</div>
</body></html>