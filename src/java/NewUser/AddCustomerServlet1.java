package NewUser;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet(name = "AddCustomerServlet1", urlPatterns = {"/AddCustomerServlet1"})
public class AddCustomerServlet1 extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userEmail") == null || !"Manager".equals(session.getAttribute("userRole"))) {
            response.sendRedirect("login.jsp?error=unauthorized");
            return;
        }

        String initialDepositStr = request.getParameter("initialDeposit");

        // 🧩 Phase 2: Adding initial deposit
        if (initialDepositStr != null && !initialDepositStr.trim().isEmpty()) {
            try {
                double initialDeposit = Double.parseDouble(initialDepositStr);
                int customerId = (int) session.getAttribute("CustomerID");
                User user = new User();
                boolean created = user.createAccount(customerId, "Savings", initialDeposit);
                if (created) {
                    session.setAttribute("mess", "Account created successfully!");
                    session.removeAttribute("customerRegistered"); // Reset for future additions
                    session.removeAttribute("CustomerID");
                } else {
                    session.setAttribute("mess", "Account creation failed. Please try again.");
                }
            } catch (NumberFormatException e) {
                session.setAttribute("mess", "Invalid deposit amount.");
            }
            response.sendRedirect("AddCustomer1.jsp?Account=success");
            return;
        }

        // 🧩 Phase 1: Register customer
        String name = request.getParameter("customerName");
        String email = request.getParameter("CustomerEmail");
        String phoneStr = request.getParameter("Cphone");
        String password = request.getParameter("pass");

        if (name == null || email == null || phoneStr == null || password == null ||
                name.trim().isEmpty() || email.trim().isEmpty() || phoneStr.trim().isEmpty() || password.trim().isEmpty()) {
            session.setAttribute("mess", "All fields are required.");
            response.sendRedirect("AddCustomer1.jsp");
            return;
        }

        long phone;
        try {
            phone = Long.parseLong(phoneStr);
        } catch (NumberFormatException e) {
            session.setAttribute("mess", "Invalid phone number.");
            response.sendRedirect("AddCustomer1.jsp");
            return;
        }

        User user = new User();
        int managerId = user.getManagerIDfromEmail((String) session.getAttribute("userEmail"));

        if (user.CheckCustomers(email)) {
            session.setAttribute("mess", "Email already registered.");
            response.sendRedirect("AddCustomer1.jsp");
            return;
        }

        if (user.CheckingCustomers(phone)) {
            session.setAttribute("mess", "Phone number already registered.");
            response.sendRedirect("AddCustomer1.jsp");
            return;
        }

        int customerId = user.addCustomer(name, email, phone, managerId, password);
        if (customerId > 0) {
            session.setAttribute("mess", "Customer registered. Please enter initial deposit.");
            session.setAttribute("customerRegistered", true);
            session.setAttribute("CustomerID", customerId);
        } else {
            session.setAttribute("mess", "Customer registration failed.");
        }

        response.sendRedirect("AddCustomer1.jsp");
    }

    @Override
    public String getServletInfo() {
        return "Handles customer registration and account creation.";
    }
}
