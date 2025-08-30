<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Admin Dashboard</title>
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
                background-color: rgba(255, 255, 255, 0.9);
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
    <body class="d-flex flex-column min-vh-100 LoginBackground">

        <nav class="navbar navbar-expand-lg navbar-light bg-info-subtle shadow p-2">
            <div class="container-fluid d-flex justify-content-between align-items-center">
                <div class="d-flex align-items-center">
                    <img src="https://i.pinimg.com/1200x/44/98/aa/4498aa1a32ab6c138b1b0b4d7f758f9c.jpg"
                         alt="Bank Logo"
                         width="70"
                         height="70"
                         class="rounded-circle" />
                    <h1 id="heading" class="mt-2 fs-3  fw-bold">SafeBank</h1>
                </div>


                <form action="LogoutServlet" method="post" class="d-inline">
                    <a href="AdminDashboard.jsp" class="btn custom-btn-logout fw-bold me-2">
                        &#8592; Back
                    </a>
                    <input type="submit" class="btn custom-btn-logout fw-bold " value="Logout"/>
                </form>
            </div>
        </nav>

        <!-- Branch Creation Form Card -->
        <div class="container my-5">
            <div class="card card-custom p-4">
                <%
                    String msg = (String) session.getAttribute("mess");
                    if (msg != null) {
                        String alertClass = msg.toLowerCase().contains("success") ? "alert-success" : "alert-danger";
                %>
                <div class="alert <%= alertClass%>"><%= msg%></div>
                <%
                        session.removeAttribute("message");
                    }
                %>

                <h2 class="text-center mb-4">Add new Customer</h2>
                <form action="AddCustomerServlet" method="post">
                    <div class="mb-3">
                        <label for="customerName" class="form-label">Enter Customer Name</label>
                        <input type="text" class="form-control" id="customerName" name="customerName" required>
                    </div>
                    <div class="mb-3">
                        <label for="CustomerEmail" class="form-label">Enter Customer Email</label>
                        <input type="text" class="form-control" id="CustomerEmail" name="CustomerEmail" required>
                    </div>
                    <div class="mb-3">
                        <label for="Cphone" class="form-label">Enter Customer Phone Number</label>
                        <input type="text" class="form-control" id="Cphone" name="Cphone" required>
                    </div>
                    <div class="mb-3">
                        <label for="pass" class="form-label">Enter Customer Password</label>
                        <input type="text" class="form-control" id="pass" name="pass" required>
                    </div>
                    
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
