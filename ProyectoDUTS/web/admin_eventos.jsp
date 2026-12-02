<%@page import="java.sql.*"%>
<html><head><meta charset="UTF-8"><title>Admin Eventos</title><style>body{font-family:Arial;margin:20px}input{padding:10px;margin:5px}.btn{background:#006633;color:white;padding:10px 16px;border:none;border-radius:8px}table{width:100%;border-collapse:collapse}th,td{padding:10px;border-bottom:1px solid #ddd}</style></head>
<body><h2 style="color:#006633">CRUD Eventos - Admin</h2>
<form action="CrearEventoServlet" method="post">
<input type="text" name="titulo" placeholder="Título" required>
<input type="text" name="descripcion" placeholder="Descripción" required>
<input type="date" name="fecha" required>
<input type="text" name="lugar" placeholder="Lugar" required>
<input type="number" name="recompensa" placeholder="Recompensa DUTS" required>
<button class="btn">Crear evento</button></form><br>
<table><tr><th>Título</th><th>Fecha</th><th>Recompensa</th><th>Acción</th></tr>
<%
 Connection con=conexion.Conexion.conectar(); ResultSet rs=con.createStatement().executeQuery("SELECT * FROM eventos");
 while(rs.next()){ %><tr><td><%=rs.getString("titulo")%></td><td><%=rs.getDate("fecha_evento")%></td><td><%=rs.getInt("recompensa_duts")%></td><td><a href="EliminarEventoServlet?id=<%=rs.getInt("id")%>">Eliminar</a></td></tr><% } con.close();
%>
</table><p><a href="dashboard.jsp">Volver</a></p></body></html>