/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package NewUser;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "CustomerOperationServlet", urlPatterns = {"/CustomerOperationServlet"})
public class CustomerOperationServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
    if (session == null) {
        response.sendRedirect("CustomerDashboard.jsp"); // Or a login page
        return;
    }

    
        String amountStr = request.getParameter("amount");
        double convertedAmount = Double.parseDouble(amountStr);
        String option = (String) session.getAttribute("option");
        
        String customerEmail = (String) session.getAttribute("userEmail");

        User customerUser = new User();
        int custID = customerUser.getCustomerIDFromEmail(customerEmail);
        int accountID = customerUser.GetAccountIDFromCustomerId(custID);
        

        int result = customerUser.Transaction(accountID, option, convertedAmount);

        if (result==1) {
            session.setAttribute("message", "Amount to be withdrawn is more than balance");
            
        } else if(result==2){
            session.setAttribute("message", "Withdraw took place successfully");
        }
        else if(result==3)
        {
             session.setAttribute("message", "Deposit took place successfully");
        }
        else if(result==0)
        {
            session.setAttribute("message", "Some error in database try again");
        }

        response.sendRedirect("CustomerOperation.jsp");
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}
