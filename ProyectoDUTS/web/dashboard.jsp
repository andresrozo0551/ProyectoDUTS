<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String nombre = (String) session.getAttribute("nombre");
    String saldo = (String) session.getAttribute("saldo");
    if (nombre == null) { response.sendRedirect("login.html"); return; }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard - DUTS UTS</title>
<style>
    body{font-family:Arial; margin:0; background:#F4F7F5}
    .header{background:#006633; color:white; padding:15px 30px; display:flex; justify-content:space-between; align-items:center}
    .header h1{font-size:22px; margin:0}
    .header a{color:white; text-decoration:none; margin-left:15px; font-weight:bold; font-size:14px}
    .hero{position:relative; height:280px; overflow:hidden}
    .hero img{width:100%; height:280px; object-fit:cover}
    .hero-text{position:absolute; bottom:20px; left:30px; color:white; background:rgba(0,102,51,0.85); padding:15px 20px; border-radius:10px}
    .hero-text h2{margin:0; font-size:26px}
    .hero-text p{margin:5px 0 0; font-size:15px}
    .cards{display:flex; gap:20px; padding:25px 30px; flex-wrap:wrap}
    .card{background:white; flex:1; min-width:250px; padding:20px; border-radius:12px; box-shadow:0 2px 8px rgba(0,0,0,0.08); border-top:5px solid #006633}
    .card h3{color:#006633; margin:0 0 10px; font-size:18px}
    .card .big{font-size:32px; font-weight:bold; color:#006633}
    .card p{font-size:14px; color:#555}
    .btn{display:inline-block; background:#006633; color:white; padding:10px 18px; border-radius:8px; text-decoration:none; font-size:14px; font-weight:bold; margin-top:10px}
    .btn-yellow{background:#FFCC00; color:#006633}
    .galeria{display:flex; gap:20px; padding:0 30px 30px}
    .galeria img{width:50%; height:220px; object-fit:cover; border-radius:12px}
    .footer{background:#006633; color:white; text-align:center; padding:15px; font-size:13px}
</style>
</head>
<body>
    <div class="header">
        <h1>UTS | DUTS</h1>
        <div>
            <a href="mis_eventos.jsp">Mis Eventos</a>
            <a href="admin_eventos.jsp">Admin Eventos</a>
            <a href="recuperar.jsp">Recuperar</a>
            <a href="dashboard.jsp">Inicio</a>
            <a href="perfil.jsp">Mi Perfil</a>
            <a href="duts.jsp">Mis DUTS</a>
            <a href="eventos.jsp">Eventos</a>
            <a href="LogoutServlet">Cerrar sesión</a>
        </div>
    </div>

    <div class="hero">
        <img src="img/uts_entrada.jpg">
        <div class="hero-text">
            <h2>Bienvenido, <%= nombre %> 👋</h2>
            <p>Unidades Tecnológicas de Santander - Bucaramanga</p>
        </div>
    </div>

    <div class="cards">
        <div class="card">
            <h3>💰 Tu saldo DUTS</h3>
            <div class="big">$ <%= saldo %></div>
            <p>Moneda digital para estudiantes UTS</p>
            <a class="btn" href="duts.jsp">Ver movimientos</a>
        </div>
        <div class="card">
            <h3>🎓 Eventos UTS</h3>
            <p>Participa en eventos y gana DUTS por asistencia, cultura y deporte.</p>
            <a class="btn btn-yellow" href="eventos.jsp">Ver eventos</a>
        </div>
        <div class="card">
            <h3>👤 Mi Perfil</h3>
            <p>Actualiza tu programa, correo y contraseña.</p>
            <a class="btn" href="perfil.jsp">Editar perfil</a>
        </div>
    </div>

    <div class="galeria">
        <img src="img/uts_entrada.jpg" title="Entrada principal UTS - Bucaramanga">
        <img src="img/uts_noche.jpg" title="Campus UTS en la noche - Foto tomada por estudiantes">
    </div>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
<div class="card" style="margin:0 30px 20px"><h3 style="color:#006633">Comportamiento de tus DUTS</h3><canvas id="grafica" height="100"></canvas></div>
<script>
const ctx=document.getElementById('grafica');
new Chart(ctx,{type:'bar',data:{labels:['Enero','Febrero','Marzo','Abril','Mayo','Junio'],datasets:[{label:'DUTS Ganados',data:[5000,8000,3000,10000,6000,12000],backgroundColor:'#006633'},{label:'DUTS Gastados',data:[2000,3000,1000,4000,2000,5000],backgroundColor:'#FFCC00'}]},options:{responsive:true}});
</script>
<div class="card" style="margin:0 30px 20px">
<h3 style="color:#006633">🎥 Vida UTS - Bucaramanga</h3>
<div style="background:#000; border-radius:12px; text-align:center; padding:0;">
  <video height="1000" controls style="max-width:100%; border-radius:12px; display:inline-block;">
    <source src="img/video_uts.mp4" type="video/mp4">
  </video>
</div>
<p>Video grabado por estudiantes en el campus UTS Bucaramanga.</p>
</div>

<div class="card" style="margin:0 30px 20px">
<h3 style="color:#006633">📰 Noticias UTS</h3>
<p><b>Semana Cultural UTS:</b> Participa y gana hasta 10.000 DUTS.</p>
<p><b>Feria de Proyectos:</b> Presenta tu proyecto de Desarrollo de Sistemas.</p>
<a class="btn" href="admin_noticias.jsp">Ver todas las noticias</a>
</div>

    <div class="footer">© 2026 UTS - Universitaria Tecnológica de Santander | Proyecto DUTS | Bucaramanga</div>
</body>
</html>