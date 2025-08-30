package NewUser;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.sql.*;
import DataBaseConn.dbConnection;
import NewUser.User;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "AddBranchServlet", urlPatterns = {"/AddBranchServlet"})
public class AddBranchServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Optional: Get session (create if not exists)
        HttpSession session = request.getSession(false);

        // ✅ Example: get logged-in user from session (if stored previously)
        String loggedUser = (String) session.getAttribute("username"); // assuming this was set in login

        // ✅ Read parameters
        String branchName = request.getParameter("BranchName");
        String branchID = request.getParameter("BranchID");
        String branchLocation = request.getParameter("BranchLocation");

        // ✅ Call backend logic
        User u = new User();
        
        boolean result = u.addBranch(branchName, branchID, branchLocation);

        // ✅ Use session to store status
        if (result) {
            session.setAttribute("msg", "Branch creation failed.");
            
        } else {
            session.setAttribute("msg","Branch added successfully!");
        }

        // ✅ Redirect to confirmation or dashboard
        response.sendRedirect("CreateBranch.jsp");
    }

    @Override
    public String getServletInfo() {
        return "Servlet to handle adding branches.";
    }
}
