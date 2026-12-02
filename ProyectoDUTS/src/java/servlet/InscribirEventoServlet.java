package servlet;
import java.io.IOException;import java.sql.*;
import javax.servlet.annotation.WebServlet;import javax.servlet.http.*;
@WebServlet("/InscribirEventoServlet")
public class InscribirEventoServlet extends HttpServlet{
 protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException{
  HttpSession s=request.getSession(); Integer uid=(Integer)s.getAttribute("id"); int eid=Integer.parseInt(request.getParameter("evento_id"));
  try{ Connection con=conexion.Conexion.conectar();
   PreparedStatement check=con.prepareStatement("SELECT * FROM inscripciones WHERE usuario_id=? AND evento_id=?"); check.setInt(1,uid); check.setInt(2,eid);
   if(check.executeQuery().next()){ con.close(); response.sendRedirect("eventos.jsp?ya=1"); return; }
   PreparedStatement ev=con.prepareStatement("SELECT * FROM eventos WHERE id=?"); ev.setInt(1,eid); ResultSet r=ev.executeQuery(); r.next(); int recompensa=r.getInt("recompensa_duts"); String titulo=r.getString("titulo");
   PreparedStatement ins=con.prepareStatement("INSERT INTO inscripciones(usuario_id,evento_id) VALUES(?,?)"); ins.setInt(1,uid); ins.setInt(2,eid); ins.executeUpdate();
   PreparedStatement up=con.prepareStatement("UPDATE usuarios SET saldo_duts=saldo_duts+? WHERE id=?"); up.setInt(1,recompensa); up.setInt(2,uid); up.executeUpdate();
   PreparedStatement mv=con.prepareStatement("INSERT INTO movimientos(usuario_id,tipo,monto,descripcion) VALUES(?,'GANADO',?,?)"); mv.setInt(1,uid); mv.setInt(2,recompensa); mv.setString(3,"Evento: "+titulo); mv.executeUpdate();
   // Actualizar saldo en sesión
   PreparedStatement q=con.prepareStatement("SELECT saldo_duts FROM usuarios WHERE id=?"); q.setInt(1,uid); ResultSet rs2=q.executeQuery(); rs2.next(); s.setAttribute("saldo", String.valueOf(rs2.getInt("saldo_duts")));
   con.close(); response.sendRedirect("eventos.jsp?ok=1");
  }catch(Exception e){ e.printStackTrace(); response.getWriter().println("ERROR: "+e.getMessage()); }
 }
}