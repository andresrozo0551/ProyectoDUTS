<%@page import="java.sql.*"%><%
 Integer id=(Integer)session.getAttribute("id"); if(id==null){response.sendRedirect("login.html");return;}
%>
<html><head><meta charset="UTF-8"><title>Mis Eventos</title><style>body{font-family:Arial;margin:0;background:#F4F7F5}.header{background:#006633;color:white;padding:15px 30px;display:flex;justify-content:space-between}.header a{color:white;text-decoration:none;margin-left:15px;font-weight:bold}.card{background:white;margin:20px 30px;padding:20px;border-radius:12px}.btn{background:#cc0000;color:white;padding:10px 16px;border:none;border-radius:8px;font-weight:bold}</style></head>
<body><div class="header"><h1>UTS | DUTS</h1><div><a href="dashboard.jsp">Inicio</a><a href="eventos.jsp">Eventos</a><a href="mis_eventos.jsp">Mis Eventos</a><a href="LogoutServlet">Cerrar sesión</a></div></div>
<h2 style="padding:0 30px;color:#006633">Mis eventos inscritos</h2>
<%
 try{ Connection con=conexion.Conexion.conectar();
 PreparedStatement ps=con.prepareStatement("SELECT e.* FROM eventos e JOIN inscripciones i ON e.id=i.evento_id WHERE i.usuario_id=?");
 ps.setInt(1,id); ResultSet rs=ps.executeQuery();
 while(rs.next()){ %>
<div class="card"><h3><%=rs.getString("titulo")%></h3><p><%=rs.getString("descripcion")%> | <%=rs.getDate("fecha_evento")%> | <%=rs.getString("lugar")%></p>
<form action="CancelarEventoServlet" method="post"><input type="hidden" name="evento_id" value="<%=rs.getInt("id")%>"><button class="btn">Cancelar inscripción</button></form></div>
<% } con.close(); }catch(Exception e){ out.println(e.getMessage()); } %>
</body></html>