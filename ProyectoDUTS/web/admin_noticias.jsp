<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
    if(session.getAttribute("id")==null){ response.sendRedirect("login.html"); return; }
%>
<html><head><meta charset="UTF-8"><title>Admin Noticias</title>
<style>
body{font-family:Arial;margin:20px;background:#F4F7F5}
input{padding:10px;margin:5px}
.btn{background:#132F20;color:white;padding:10px 16px;border:none;border-radius:8px;cursor:pointer}
table{width:100%;border-collapse:collapse;background:white}
th,td{padding:10px;border-bottom:1px solid #ddd;text-align:left}
th{background:#132F20;color:white}
</style></head>
<body>
<h2 style="color:#132F20">CRUD Noticias - UTS</h2>
<form action="CrearNoticiaServlet" method="post">
<input type="text" name="titulo" placeholder="Título de la noticia" required>
<input type="text" name="descripcion" placeholder="Descripción" required>
<input type="date" name="fecha" required>
<button class="btn">Publicar noticia</button>
</form><br>
<table><tr><th>Título</th><th>Fecha</th><th>Acción</th></tr>
<%
 Connection con=conexion.Conexion.conectar();
 ResultSet rs=con.createStatement().executeQuery("SELECT * FROM noticias ORDER BY fecha DESC");
 while(rs.next()){
%>
<tr>
<td><b><%=rs.getString("titulo")%></b><br><%=rs.getString("descripcion")%></td>
<td><%=rs.getDate("fecha")%></td>
<td>
<form action="EliminarNoticiaServlet" method="post" style="display:inline">
<input type="hidden" name="id" value="<%=rs.getInt("id")%>">
<button class="btn" style="background:#6D100A">Eliminar</button>
</form>
</td>
</tr>
<% } con.close(); %>
</table>
<p><a href="dashboard.jsp">Volver</a></p>
</body></html>