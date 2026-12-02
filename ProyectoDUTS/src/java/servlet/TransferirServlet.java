package servlet;
import java.io.IOException;import java.sql.*;
import javax.servlet.annotation.WebServlet;import javax.servlet.http.*;
@WebServlet("/TransferirServlet")
public class TransferirServlet extends HttpServlet{
 protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException{
  HttpSession s=request.getSession(); Integer miId=(Integer)s.getAttribute("id");
  String correoDestino=request.getParameter("correo_destino");
  int monto=Integer.parseInt(request.getParameter("monto"));
  String desc=request.getParameter("descripcion");
  try{ Connection con=conexion.Conexion.conectar(); con.setAutoCommit(false);
   PreparedStatement ps1=con.prepareStatement("SELECT * FROM usuarios WHERE id=?"); ps1.setInt(1,miId); ResultSet r1=ps1.executeQuery(); r1.next(); int miSaldo=r1.getInt("saldo_duts");
   PreparedStatement ps2=con.prepareStatement("SELECT * FROM usuarios WHERE correo=?"); ps2.setString(1,correoDestino); ResultSet r2=ps2.executeQuery();
   if(!r2.next() || miSaldo < monto){ con.rollback(); con.close(); response.sendRedirect("duts.jsp?error=1"); return; }
   int idDestino=r2.getInt("id");
   PreparedStatement a=con.prepareStatement("UPDATE usuarios SET saldo_duts=saldo_duts-? WHERE id=?"); a.setInt(1,monto); a.setInt(2,miId); a.executeUpdate();
   PreparedStatement b=con.prepareStatement("UPDATE usuarios SET saldo_duts=saldo_duts+? WHERE id=?"); b.setInt(1,monto); b.setInt(2,idDestino); b.executeUpdate();
   PreparedStatement m1=con.prepareStatement("INSERT INTO movimientos(usuario_id,tipo,monto,descripcion) VALUES(?,'ENVIO',?,?)"); m1.setInt(1,miId); m1.setInt(2,monto); m1.setString(3,"Envio a "+correoDestino+" - "+desc); m1.executeUpdate();
   PreparedStatement m2=con.prepareStatement("INSERT INTO movimientos(usuario_id,tipo,monto,descripcion) VALUES(?,'RECIBIDO',?,?)"); m2.setInt(1,idDestino); m2.setInt(2,monto); m2.setString(3,"Recibido de "+s.getAttribute("correo")+" - "+desc); m2.executeUpdate();
   con.commit(); con.close();
   s.setAttribute("saldo", String.valueOf(miSaldo-monto));
   response.sendRedirect("duts.jsp?ok=1");
  }catch(Exception e){ e.printStackTrace(); response.getWriter().println("ERROR: "+e.getMessage()); }
 }
}