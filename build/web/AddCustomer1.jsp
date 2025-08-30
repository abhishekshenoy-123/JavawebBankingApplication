<%@ page import="java.util.*, jakarta.servlet.http.*, jakarta.servlet.*" %>
<%@ page session="true" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Customer</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">

    <style>
        .LoginBackground {
            background-image: url('https://i.pinimg.com/736x/95/41/ea/9541eacc6e81e64d5b87742d5fb10854.jpg');
            background-repeat: no-repeat;
            background-position: center;
            background-size: cover;
            flex: 1;
        }

        .custom-btn {
            background-image: url('https://i.pinimg.com/736x/b3/4c/9d/b34c9dc8b9b1dc965c9265a4dcd9d46a.jpg');
            background-repeat: no-repeat;
            background-position: center;
            background-size: cover;
            color: black;
            border: 1px solid rgba(255, 255, 255, 0.3);
            padding: 25px;
            width: 100%;
            max-width: 300px;
            transition: all 0.3s ease;
        }

        .custom-btn-logout {
            color: black;
            background-image: url('https://i.pinimg.com/736x/ad/c1/eb/adc1eb652d1e4a10a6c1e2745729247d.jpg');
            background-repeat: no-repeat;
            background-position: center;
            background-size: cover;
            width: 100px;
            padding: 15px;
        }

        .custom-btn:hover {
            background-image: url('https://i.pinimg.com/736x/d0/03/e2/d003e28cabdd23c77e3b5f1e422a1040.jpg');
            transform: scale(1.05);
        }

        .card-custom {
            background-color: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.2);
        }

        @media(max-width: 768px) {
            .custom-btn, .custom-btn-logout {
                width: 100%;
            }
        }
    </style>
</head>
<body class="flex-grow-1 d-flex flex-column min-vh-100 LoginBackground">

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-info-subtle shadow p-2">
        <div class="container-fluid d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center">
                <img src="https://i.pinimg.com/1200x/44/98/aa/4498aa1a32ab6c138b1b0b4d7f758f9c.jpg"
                     alt="Bank Logo"
                     width="70"
                     height="70"
                     class="rounded-circle" />
                <h1 id="heading" class="mt-2 fs-3 fw-bold ms-2">SafeBank</h1>
            </div>

            <form action="LogoutServlet" method="post" class="d-inline">
                <a href="ManagerDashboard.jsp" class="btn custom-btn-logout fw-bold me-2">&#8592; Back</a>
                <input type="submit" class="btn custom-btn-logout fw-bold" value="Logout"/>
            </form>
        </div>
    </nav>

    <!-- Alert Message -->
    <div class="container my-4">
        <% String mess = (String) session.getAttribute("mess");
           if (mess != null) {
               String alertClass = mess.toLowerCase().contains("success") ? "alert-success" : "alert-danger"; %>
            <div class="alert <%= alertClass %>"><%= mess %></div>
        <% session.removeAttribute("mess"); } %>
    </div>

    <!-- Main Form Card -->
    <div class="container my-4">
        <div class="card card-custom p-4">
            <h2 class="text-center mb-4">Add New Customer</h2>

            <form method="post" action="AddCustomerServlet1">
                <%
                    Object regObj = session.getAttribute("customerRegistered");
                    boolean registered = regObj != null && regObj.toString().equals("true");
                    String Answer=request.getParameter("Account");
                    if (registered) {
                %>
                    <!-- Phase 2: Initial Deposit -->
                    <div class="mb-3">
                        <label class="form-label">Enter Initial Deposit</label>
                        <input type="number" step="10" name="initialDeposit" class="form-control" required />
                    </div>
                <%      
                    } else { 
                %>
                    <!-- Phase 1: Customer Info -->
                    <div class="mb-3">
                        <label class="form-label">Enter Customer Name</label>
                        <input type="text" name="customerName" class="form-control" required />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Enter Customer Email</label>
                        <input type="email" name="CustomerEmail" class="form-control" autocomplete="new-Email" required />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Enter Customer Phone Number</label>
                        <input type="text" name="Cphone" class="form-control" required />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Enter Customer Password</label>
                        <input type="password" name="pass" class="form-control" autocomplete="new-Password" required />
                    </div>
                <% } %>

                <div class="text-center">
                    <button type="submit" class="btn btn-primary px-5">Submit</button>
                </div>
            </form>
        </div>
    </div>

    <!-- Footer -->
    <div id="Footer" class="mt-auto">
        <footer class="bg-info-subtle text-center p-4">
            <p class="mb-3 mt-3">© 2025 SafeBank. All rights reserved.</p>
            <p>
                <a href="#" class="text-decoration-none mx-2">Privacy Policy</a> |
                <a href="#" class="text-decoration-none mx-2">Terms & Conditions</a> |
                <a href="mailto:support@safebank.com" class="text-decoration-none mx-2">Contact Us</a>
            </p>
        </footer>
    </div>

</body>
</html>
