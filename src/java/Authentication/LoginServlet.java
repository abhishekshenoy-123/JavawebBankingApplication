package Authentication;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import NewUser.User;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String UserEmail = req.getParameter("email");
        String UserPassword = req.getParameter("password");
        String UserRole = req.getParameter("role");

        HttpSession session = req.getSession();
        User userLogin = new User();

        // Admin login (hardcoded)
        if ("Admin".equalsIgnoreCase(UserRole)) {
            if (UserEmail.equals(userLogin.getAdminemail()) &&
                UserPassword.equals(userLogin.getAdminPassword())) {

                session.setAttribute("userEmail", UserEmail);
                session.setAttribute("userRole", UserRole);               
                resp.sendRedirect("AdminDashboard.jsp");
                return;
            } else {
                
                resp.sendRedirect("login.jsp?login=invalid&&role="+UserRole);
                return;
            }
        }

        // Manager / Customer login (DB-based)
        boolean result = userLogin.Login(UserEmail, UserPassword, UserRole);
        
        if (result) {
            session.setAttribute("userEmail", UserEmail);
            session.setAttribute("userRole", UserRole);
            if ("Manager".equalsIgnoreCase(UserRole)) {
                session.setAttribute("ManagerEmail",UserEmail);
                resp.sendRedirect("ManagerDashboard.jsp?login=success");
            } else if ("Customer".equalsIgnoreCase(UserRole)) {
                session.setAttribute("CustomerEmail",UserEmail);
                resp.sendRedirect("CustomerDashboard.jsp?login=success");
            } else {
                resp.sendRedirect("login.jsp?login=invalid&&role="+UserRole);
            }
        } else {
           
            resp.sendRedirect("login.jsp?login=invalid&&role="+UserRole);
        }
    }

    @Override
    public String getServletInfo() {
        return "Handles login logic for Admin, Manager, and Customer.";
    }
}
