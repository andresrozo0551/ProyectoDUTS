package servlet;
import java.io.IOException;import java.sql.*;
import javax.servlet.annotation.WebServlet;import javax.servlet.http.*;
@WebServlet("/PerfilServlet")
public class PerfilServlet extends HttpServlet{
 protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException{
  HttpSession s=request.getSession(); Integer id=(Integer)s.getAttribute("id");
  String nombre=request.getParameter("nombre"); String programa=request.getParameter("programa"); String clave=request.getParameter("clave");
  try{ Connection con=conexion.Conexion.conectar();
   if(clave!=null && !clave.isEmpty()){
     PreparedStatement ps=con.prepareStatement("UPDATE usuarios SET nombre=?, programa=?, clave=? WHERE id=?");
     ps.setString(1,nombre);ps.setString(2,programa);ps.setString(3,clave);ps.setInt(4,id);ps.executeUpdate();
   }else{
     PreparedStatement ps=con.prepareStatement("UPDATE usuarios SET nombre=?, programa=? WHERE id=?");
     ps.setString(1,nombre);ps.setString(2,programa);ps.setInt(3,id);ps.executeUpdate();
   }
   con.close(); s.setAttribute("nombre",nombre); s.setAttribute("programa",programa);
   response.sendRedirect("perfil.jsp?ok=1");
  }catch(Exception e){ e.printStackTrace(); response.getWriter().println("ERROR: "+e.getMessage()); }
 }
}