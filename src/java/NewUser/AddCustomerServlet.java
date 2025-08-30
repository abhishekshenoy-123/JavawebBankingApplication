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
import NewUser.User;
/**
 *
 * @author abhi
 */
@WebServlet(name = "AddCustomerServlet", urlPatterns = {"/AddCustomerServlet"})
public class AddCustomerServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        String CustomerName = request.getParameter("customerName");
        String CustomerEmail = request.getParameter("CustomerEmail");
        String CustomerPhoneNumber = request.getParameter("Cphone");
        String CustomerPassword = request.getParameter("pass");
        

        if (session == null || session.getAttribute("userEmail") == null
                || !"Manager".equals(session.getAttribute("userRole"))) {
            // User is not logged in or not a manager — redirect or show error
            response.sendRedirect("login.jsp?error=unauthorized");
            return;
        }
        String ManagerEmail = (String) session.getAttribute("userEmail");
        User users=new User();
        int ManagerID=users.getManagerIDfromEmail(ManagerEmail);
        long PhoneNo=Long.parseLong(CustomerPhoneNumber);
        Boolean result=users.CheckCustomers(CustomerEmail);
        Boolean phoneresult=users.CheckingCustomers(PhoneNo);
        if(result==true)
        {
            session.setAttribute("mess","Email already registered");
            response.sendRedirect("AddCustomer.jsp");
            return;
        }
        if(phoneresult==true)
        {
            session.setAttribute("mess","PhoneNumber already registered");
            response.sendRedirect("AddCustomer.jsp");
            return;
        }
        int customerId=users.addCustomer(CustomerName, CustomerEmail, PhoneNo, ManagerID, CustomerPassword);
        session.setAttribute("CustomerID",customerId);
        if(customerId>0)
        {
            session.setAttribute("mess","Successfully registered");
            response.sendRedirect("AddCustomer.jsp");
            return;
        }
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
