package servlet;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EliminarNoticiaServlet")
public class EliminarNoticiaServlet extends HttpServlet{
 protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException{
  try{
   Connection con=conexion.Conexion.conectar();
   PreparedStatement ps=con.prepareStatement("DELETE FROM noticias WHERE id=?");
   ps.setInt(1,Integer.parseInt(req.getParameter("id")));
   ps.executeUpdate(); con.close();
   res.sendRedirect("admin_noticias.jsp");
  }catch(Exception e){ e.printStackTrace(); }
 }
}