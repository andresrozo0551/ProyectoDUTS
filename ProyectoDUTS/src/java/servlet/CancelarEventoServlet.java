package servlet;
import java.io.IOException;import java.sql.*;
import javax.servlet.annotation.WebServlet;import javax.servlet.http.*;
@WebServlet("/CancelarEventoServlet")
public class CancelarEventoServlet extends HttpServlet{
 protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException{
  HttpSession s=request.getSession(); Integer uid=(Integer)s.getAttribute("id");
  int eid=Integer.parseInt(request.getParameter("evento_id"));
  try{ Connection con=conexion.Conexion.conectar();
   PreparedStatement del=con.prepareStatement("DELETE FROM inscripciones WHERE usuario_id=? AND evento_id=?");
   del.setInt(1,uid); del.setInt(2,eid); del.executeUpdate();
   // Quitar la recompensa que ganó
   PreparedStatement ev=con.prepareStatement("SELECT recompensa_duts FROM eventos WHERE id=?"); ev.setInt(1,eid); ResultSet r=ev.executeQuery(); r.next(); int rec=r.getInt(1);
   PreparedStatement up=con.prepareStatement("UPDATE usuarios SET saldo_duts=saldo_duts-? WHERE id=?"); up.setInt(1,rec); up.setInt(2,uid); up.executeUpdate();
   PreparedStatement mv=con.prepareStatement("INSERT INTO movimientos(usuario_id,tipo,monto,descripcion) VALUES(?,'CANCELADO',?,?)"); mv.setInt(1,uid); mv.setInt(2,rec); mv.setString(3,"Canceló evento ID "+eid); mv.executeUpdate();
   PreparedStatement q=con.prepareStatement("SELECT saldo_duts FROM usuarios WHERE id=?"); q.setInt(1,uid); ResultSet rs2=q.executeQuery(); rs2.next(); s.setAttribute("saldo",String.valueOf(rs2.getInt(1)));
   con.close(); response.sendRedirect("mis_eventos.jsp?cancelado=1");
  }catch(Exception e){ e.printStackTrace(); response.getWriter().println("ERROR: "+e.getMessage()); }
 }
}