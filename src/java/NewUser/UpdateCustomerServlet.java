package NewUser;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.http.HttpSession;
@WebServlet(name = "UpdateCustomerServlet", urlPatterns = {"/UpdateCustomerServlet"})
public class UpdateCustomerServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String currentEmail = request.getParameter("emailCustomer");
        String newEmail = request.getParameter("email");
        String newPhone = request.getParameter("phone");
        HttpSession session = request.getSession(false);

        User user = new User();
        int customerID = user.getCustomerIDFromEmail(currentEmail);

        if (customerID == -1) {
            response.sendRedirect("UpdateCustomer.jsp?message=Customer not found.");
            return;
        }

        boolean updated = false;
        String ManagerEmail= (String) session.getAttribute("ManagerEmail");
        // Update email if provided
        int ManagerID=user.getManagerIDfromEmail(ManagerEmail);
        int ManagerIDofCustomer=user.getManagerIDfromCustomer(currentEmail);
        if(ManagerID!=ManagerIDofCustomer)
        {
            response.sendRedirect("UpdateCustomer.jsp?message=Customer registered but not under you");
            return;
        }
        if (newEmail != null && !newEmail.trim().isEmpty()) {
            user.updateEmail(customerID, newEmail);
            updated = true;
        }

        // Update phone if provided
        if (newPhone != null && !newPhone.trim().isEmpty()) {
            try {
                long phoneLong = Long.parseLong(newPhone);
                user.updatePhoneNumber(customerID, phoneLong);
                updated = true;
            } catch (NumberFormatException e) {
                response.sendRedirect("UpdateCustomer.jsp?message=Invalid phone number format.");
                return;
            }
        }

        if (updated) {
            response.sendRedirect("UpdateCustomer.jsp?message=Customer details updated successfully!");
        } else {
            response.sendRedirect("UpdateCustomer.jsp?message=No updates were made. Please fill at least one field.");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/plain");
        response.getWriter().write("UpdateCustomerServlet is alive!");
    }

    @Override
    public String getServletInfo() {
        return "Servlet to update customer email and/or phone number.";
    }
}
