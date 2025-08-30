/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package NewUser;

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 *
 * @author abhi
 */
public class UpdatingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String currentEmail = request.getParameter("emailCustomer");
        String newEmail = request.getParameter("email");
        String newPhone = request.getParameter("phone");

        User user = new User();
        int customerID = user.getCustomerIDFromEmail(currentEmail);

        if (customerID == -1) {
            response.sendRedirect("UpdateCustomer.jsp?message=Customer not found.");
            return;
        }

        boolean updated = false;

        // Update email if provided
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
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
