package servlet;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EliminarEventoServlet")
public class EliminarEventoServlet extends HttpServlet{
 protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException{
  try{
   Connection con=conexion.Conexion.conectar();
   int id=Integer.parseInt(req.getParameter("id"));
   PreparedStatement delIns=con.prepareStatement("DELETE FROM inscripciones WHERE evento_id=?");
   delIns.setInt(1,id); delIns.executeUpdate();
   PreparedStatement ps=con.prepareStatement("DELETE FROM eventos WHERE id=?");
   ps.setInt(1,id); ps.executeUpdate();
   con.close(); res.sendRedirect("admin_eventos.jsp");
  }catch(Exception e){ e.printStackTrace(); }
 }
}