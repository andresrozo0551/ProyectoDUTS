package servlet;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/CrearNoticiaServlet")
public class CrearNoticiaServlet extends HttpServlet{
 protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException{
  req.setCharacterEncoding("UTF-8");
  try{
   Connection con=conexion.Conexion.conectar();
   PreparedStatement ps=con.prepareStatement("INSERT INTO noticias(titulo,descripcion,fecha) VALUES(?,?,?)");
   ps.setString(1,req.getParameter("titulo"));
   ps.setString(2,req.getParameter("descripcion"));
   ps.setString(3,req.getParameter("fecha"));
   ps.executeUpdate(); con.close();
   res.sendRedirect("admin_noticias.jsp");
  }catch(Exception e){ e.printStackTrace(); }
 }
}