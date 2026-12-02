package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String correo = request.getParameter("correo");
        String clave = request.getParameter("clave");

        Connection con = conexion.Conexion.conectar();

        if (con == null) {
            response.getWriter().println("ERROR: No conecto a MySQL en 127.0.0.1:8080. Revisa Output -> Error conexion");
            return;
        }

        try {
            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM usuarios WHERE correo=? AND clave=?");
            ps.setString(1, correo);
            ps.setString(2, clave);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession sesion = request.getSession();
sesion.setAttribute("id", rs.getInt("id"));
sesion.setAttribute("nombre", rs.getString("nombre"));
sesion.setAttribute("correo", rs.getString("correo"));
sesion.setAttribute("programa", rs.getString("programa"));
sesion.setAttribute("saldo", rs.getString("saldo_duts"));
response.sendRedirect("dashboard.jsp");
            } else {
                response.sendRedirect("login.html?error=1");
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}