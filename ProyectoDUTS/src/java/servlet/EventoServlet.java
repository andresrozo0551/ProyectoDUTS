// CrearEventoServlet
package servlet; import java.io.IOException;import java.sql.*;import javax.servlet.annotation.WebServlet;import javax.servlet.http.*;
@WebServlet("/CrearEventoServlet") public class CrearEventoServlet extends HttpServlet{
 protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException{
  try{ Connection con=conexion.Conexion.conectar(); PreparedStatement ps=con.prepareStatement("INSERT INTO eventos(titulo,descripcion,fecha_evento,lugar,recompensa_duts) VALUES(?,?,?,?,?)");
  ps.setString(1,req.getParameter("titulo")); ps.setString(2,req.getParameter("descripcion")); ps.setString(3,req.getParameter("fecha")); ps.setString(4,req.getParameter("lugar")); ps.setInt(5,Integer.parseInt(req.getParameter("recompensa"))); ps.executeUpdate(); con.close(); res.sendRedirect("admin_eventos.jsp"); }catch(Exception e){ e.printStackTrace(); }
 }
}
// EliminarEventoServlet
package servlet; import java.io.IOException;import java.sql.*;import javax.servlet.annotation.WebServlet;import javax.servlet.http.*;
@WebServlet("/EliminarEventoServlet") public class EliminarEventoServlet extends HttpServlet{
 protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException{
  try{ Connection con=conexion.Conexion.conectar(); PreparedStatement ps=con.prepareStatement("DELETE FROM eventos WHERE id=?"); ps.setInt(1,Integer.parseInt(req.getParameter("id"))); ps.executeUpdate(); con.close(); res.sendRedirect("admin_eventos.jsp"); }catch(Exception e){ e.printStackTrace(); }
 }
}