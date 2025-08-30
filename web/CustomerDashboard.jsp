<%-- 
    Document   : MangerDashboard
    Created on : Jul 23, 2025, 3:31:25 PM
    Author     : abhi
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Customer Dashboard</title>
            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">

        <script>
            window.onload = function() {
            const param = new URLSearchParams(window.location.search);
            if (param.get("login") === "success") {
                alert("Customer Login successful!");
            };
        };
        </script>
       <style>
        .LoginBackground {
            background-image: url('https://i.pinimg.com/736x/95/41/ea/9541eacc6e81e64d5b87742d5fb10854.jpg');
            background-repeat: no-repeat;
            background-position: center;
            background-size: cover;
            flex: 1;
        }

        .container{
            margin-top: 130px;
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
            transition: all 0.3s ease;
        }

        .custom-btn:hover {
            background-image: url('https://i.pinimg.com/736x/d0/03/e2/d003e28cabdd23c77e3b5f1e422a1040.jpg');
            transform: scale(1.05);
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

        #heading {
            font-size: 1.75rem;
        }

        .row h1 {
            font-size: 1.5rem;
        }

        .row {
            width: 100%;
        }
        img[alt="Bank Logo"]
        {
            width:70px;
            height:70px;
        }
        @media(max-width:990px)
        {
            img[alt="Bank Logo"]
            {
                width:120px;
                height:120px;
            }
            #heading {
            font-size: 4rem;
            }
        }

        @media (max-width: 991.98px) {
            .custom-container{
                height:600px;
            }
            .custom-btn h1 {
                font-size: 1.5rem;
            }
            .custom-btn{
                font-size: 2rem;
            }
            .welcome-text {
                font-size: 2rem !important;
            }
            .container{
                margin-top: 500px;
            }
            .navbar{
                padding:40px;
            }
            .custom-btn-logout{
                height:90px;
                width:190px;
                font-size:2rem;
            }
        }

        @media (min-width: 992px) {
            .custom-btn h1 {
                font-size: 1.8rem;
            }
            .navbar{
                padding:8px;
            }
        }

        /* Custom style for the larger footer */
        .custom-footer {
            min-height: 15vh;
        }

        /* ✅ New Media Query: Increase footer font size for screens <= 800px */
        @media (max-width: 800px) {
            footer.custom-footer p {
                font-size: 100px;
            }
            footer.custom-footer a {
                font-size: 100px;
            }
        }
    </style>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body class="d-flex flex-column min-vh-100 LoginBackground">
    <%--
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);
    --%>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-info-subtle shadow">
        <div class="container-fluid d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center">
                <img src="https://i.pinimg.com/1200x/44/98/aa/4498aa1a32ab6c138b1b0b4d7f758f9c.jpg"
                     alt="Bank Logo" class="rounded-circle" />
                <h1 id="heading" class="fw-bold mt-2">SafeBank</h1>
            </div>
            <form action="LogoutServlet" method="post" class="d-inline">
                <input type="submit" class="btn custom-btn-logout fw-bold" value="Logout"/>
            </form>
        </div>
    </nav>

    <!-- Main Container -->
    <div class="container border custom-container mb-4 py-5 px-3" style="background-color: #f0f8ff; backdrop-filter: blur(10px); border-radius: 10px;">
        
        <%
            
            String role = (String) session.getAttribute("userRole");
            
            if(session==null || role==null)
            {
                response.sendRedirect("index.jsp");
                return;
            }
        %>

        <!-- Welcome Text -->
        <div class="row justify-content-center">
            <h1 class="text-center mb-5 fw-bold welcome-text fs-1">
                Welcome to <%= role %> Dashboard
            </h1>
        </div>

        <!-- Button Row -->
        
        <div class="row ps-4 justify-content-center text-center">
            <!-- Create Branch Button -->
            

            <!-- Create Manager Button -->
            <div class="col-12 col-lg-6 mb-5">
                <a href="CustomerOperation.jsp?option=Deposit" style="text-decoration: none;">
                    <div class="btn custom-btn w-100">
                        <h1>Deposit</h1>
                        
                    </div>
                </a>
            </div>
            <div class="col-12 col-lg-6 mb-5">
                <a href="CustomerOperation.jsp?option=Withdraw" style="text-decoration: none;">
                    <div class="btn custom-btn w-100">
                        <h1 >Withdraw</h1>
                    </div>
                </a>
            </div>
            <div class="col-12 col-lg-6 mb-5 mx-auto">
                <a href="CustomerOperationBalance.jsp" style="text-decoration: none;">
                    <div class="btn custom-btn w-100">
                        <h1>View Balance</h1>
                    </div>
                </a>
            </div>
            <div class="col-12 col-lg-6 mb-5 mx-auto">
                <a href="OptionReport.jsp" style="text-decoration: none;">
                    <div class="btn custom-btn w-100">
                        <h1>Report</h1>
                    </div>
                </a>
            </div>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-info-subtle text-center p-4 mt-auto custom-footer d-flex flex-column justify-content-center">
        <p class="mb-3 mt-3">
            © 2025 SafeBank. All rights reserved.
        </p>
        <p>
            <a href="#" class="text-decoration-none mx-2">Privacy Policy</a> |
            <a href="#" class="text-decoration-none mx-2">Terms & Conditions</a> |
            <a href="mailto:support@safebank.com" class="text-decoration-none mx-2">Contact Us</a>
        </p>
    </footer>
</body>
</html>
