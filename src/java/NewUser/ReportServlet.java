/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package NewUser;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.*;
import jakarta.servlet.http.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Timestamp;
import java.time.format.DateTimeFormatter;
/**
 *
 * @author abhi
 */
@WebServlet(name = "ReportServlet", urlPatterns = {"/ReportServlet"})
public class ReportServlet extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
         String type = request.getParameter("selection");

        // Get session to access manager name and account ID
        HttpSession session = request.getSession(false);
        
        
        
        

        // Create User instance (assuming your logic is in User class)
        User user = new User();
        String customerEmail=(String)session.getAttribute("CustomerEmail");
        int custID=user.getCustomerIDFromEmail(customerEmail);
        int AccountID=user.GetAccountIDFromCustomerId(custID);
        int managerID=user.getManagerIDfromCustomer(customerEmail);
        String Name=user.getManagerName(managerID);
        
        List<Map<String, String>> transactions = user.generateReport(type, Name, AccountID);

        // Store data in request and forward to JSP
        request.setAttribute("transactions", transactions);
        request.setAttribute("reportType", type);

        request.getRequestDispatcher("Report.jsp").forward(request, response);
    }

  
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
