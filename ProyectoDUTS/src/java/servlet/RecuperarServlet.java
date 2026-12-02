package servlet;
import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RecuperarServlet")
public class RecuperarServlet extends HttpServlet{
 protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException{
  String correo = request.getParameter("correo");
  String nueva = request.getParameter("nueva");
  try{
   Connection con = conexion.Conexion.conectar();
   PreparedStatement ps = con.prepareStatement("UPDATE usuarios SET clave=? WHERE correo=?");
   ps.setString(1, nueva);
   ps.setString(2, correo);
   int n = ps.executeUpdate();
   con.close();
   if(n > 0) response.sendRedirect("login.html?recuperado=1");
   else response.sendRedirect("recuperar.jsp?error=1");
  } catch(Exception e){
   e.printStackTrace();
   response.sendRedirect("recuperar.jsp?error=1");
  }
 }
}