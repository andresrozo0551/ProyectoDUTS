    package servlet;

    import java.io.IOException;
    import java.sql.Connection;
    import java.sql.PreparedStatement;
    import javax.servlet.ServletException;
    import javax.servlet.annotation.WebServlet;
    import javax.servlet.http.HttpServlet;
    import javax.servlet.http.HttpServletRequest;
    import javax.servlet.http.HttpServletResponse;

    @WebServlet("/RegistroServlet")
    public class RegistroServlet extends HttpServlet {
        protected void doPost(HttpServletRequest request, HttpServletResponse response)
                throws ServletException, IOException {
            String nombre = request.getParameter("nombre");
            String correo = request.getParameter("correo");
            String programa = request.getParameter("programa");
            String clave = request.getParameter("clave");

            try {
                Connection con = conexion.Conexion.conectar();
                PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO usuarios(nombre, correo, programa, clave, saldo_duts) VALUES(?,?,?,?,100000)");
                ps.setString(1, nombre);
                ps.setString(2, correo);
                ps.setString(3, programa);
                ps.setString(4, clave);
                ps.executeUpdate();
                con.close();
                response.sendRedirect("login.html?registro=1");
            } catch (Exception e) {
                e.printStackTrace();
                response.getWriter().println("ERROR REGISTRO: " + e.getMessage());
            }
        }
    }