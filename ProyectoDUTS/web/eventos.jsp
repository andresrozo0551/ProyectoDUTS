<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
 Integer id=(Integer)session.getAttribute("id"); if(id==null){response.sendRedirect("login.html");return;}
%>
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Eventos UTS</title>
<style>body{font-family:Arial;margin:0;background:#F4F7F5}.header{background:#006633;color:white;padding:15px 30px;display:flex;justify-content:space-between}.header a{color:white;text-decoration:none;margin-left:15px;font-weight:bold}.card{background:white;margin:20px 30px;padding:20px;border-radius:12px}.btn{background:#FFCC00;color:#006633;padding:10px 18px;border:none;border-radius:8px;font-weight:bold;cursor:pointer}</style></head>
<body>
<div class="header"><h1>UTS | DUTS</h1><div><a href="dashboard.jsp">Inicio</a><a href="perfil.jsp">Mi Perfil</a><a href="duts.jsp">Mis DUTS</a><a href="eventos.jsp">Eventos</a><a href="LogoutServlet">Cerrar sesión</a></div></div>
<% if(request.getParameter("ok")!=null){ %><div class="card" style="color:green"><b>✅ Inscrito! Se sumaron tus DUTS al saldo.</b></div><% } %>
<% if(request.getParameter("ya")!=null){ %><div class="card" style="color:orange"><b>Ya estás inscrito en ese evento.</b></div><% } %>
<%
 try{ Connection con=conexion.Conexion.conectar();
 ResultSet rs=con.createStatement().executeQuery("SELECT * FROM eventos");
 while(rs.next()){
%>
<div class="card">
<h3 style="color:#006633"><%=rs.getString("titulo")%></h3>
<p><%=rs.getString("descripcion")%></p>
<p><b>Fecha:</b> <%=rs.getDate("fecha_evento")%> | <b>Lugar:</b> <%=rs.getString("lugar")%> | <b>Ganas:</b> <%=rs.getInt("recompensa_duts")%> DUTS</p>
<form action="InscribirEventoServlet" method="post"><input type="hidden" name="evento_id" value="<%=rs.getInt("id")%>"><button class="btn" type="submit">Inscribirme y ganar DUTS</button></form>
</div>
<% } con.close(); }catch(Exception e){ out.println(e.getMessage()); } %>
</body></html>