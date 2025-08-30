<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">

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

        img[alt="Bank Logo"] {
            width: 70px;
            height: 70px;
        }

        #heading {
            font-size: 1.75rem;
        }

        .container {
            margin-top: 130px;
        }
        
        footer{
            margin-top: 200px;
        }
        

        @media (max-width: 991.98px) {
            .custom-container {
                height: 600px;
            }

            .custom-btn h1 {
                font-size: 2.5rem;
                font-weight: bold;
            }

            .custom-btn {
                font-size: 2rem;
            }
             footer{
            margin-top: 550px;
        }

            .welcome-text {
                font-size: 3.5rem !important;
                font-weight: bold;
            }

            .container {
                margin-top: 500px;
                
            }

            .navbar {
                padding: 40px;
            }

            .custom-btn-logout {
                height: 90px;
                width: 190px;
                font-size: 2rem;
            }

            img[alt="Bank Logo"] {
                width: 120px;
                height: 120px;
            }

            #heading {
                font-size: 4rem;
            }

            footer > p {
                font-size: 25px;
            }
        }

        @media (min-width: 992px) {
            .custom-btn h1 {
                font-size: 1.8rem;
            }

            .navbar {
                padding: 8px;
            }
        }
    </style>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</head>

<body class="d-flex flex-column min-vh-100 LoginBackground">

    <!-- ✅ Navbar from login.jsp with original logout button -->
    <nav class="navbar navbar-expand-lg navbar-light bg-info-subtle shadow p-2">
        <div class="container-fluid d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center">
                <img src="https://i.pinimg.com/1200x/44/98/aa/4498aa1a32ab6c138b1b0b4d7f758f9c.jpg"
                     alt="Bank Logo" class="rounded-circle" />
                <div><h1 class="mt-2 fw-bold fs-3">SafeBank</h1></div>
            </div>
            <!-- 👇 Keeps original logout button style -->
            <form action="LogoutServlet" method="post" class="d-inline">
                <input type="submit" class="btn custom-btn-logout fw-bold" value="Logout"/>
            </form>
        </div>
    </nav>

    <!-- ✅ SESSION CHECK -->
    <%
        String role = (String) session.getAttribute("userRole");
        if (session == null || role == null) {
            response.sendRedirect("index.jsp");
            return;
        }
    %>

    <!-- Main Container -->
    <div class="container border custom-container mb-4 py-5 px-3" style="background-color: #f0f8ff; backdrop-filter: blur(10px); border-radius: 10px;">
        <!-- Welcome Text -->
        <div class="row justify-content-center">
            <h1 class="text-center mb-5 fw-bold welcome-text fs-1"id="welcome">
                Welcome to <%= role %> Dashboard
            </h1>
        </div>

        <!-- Button Row -->
        <div class="row  justify-content-center text-center">
            <div class="col-12 col-lg-6 mb-5">
                <a href="CreateBranch.jsp" style="text-decoration: none;">
                    <div class="btn custom-btn w-100 mx-auto">
                        <h1>Create new Branch</h1>
                    </div>
                </a>
            </div>

            <div class="col-12 col-lg-6 mb-5">
                <a href="AddManager.jsp" style="text-decoration: none;">
                    <div class="btn custom-btn w-100 mx-auto">
                        <h1>Create new Manager</h1>
                    </div>
                </a>
            </div>
        </div>
    </div>

    <!-- ✅ Footer from login.jsp -->
    <footer class="bg-info-subtle text-center p-4  custom-footer d-flex flex-column justify-content-center"> <!-- Added p-5, custom-footer class, and flex utilities -->
        <p class="mb-3 mt-3"> <!-- Increased text size with fs-5 -->
            <!-- Optional: Add more content here if needed to increase height -->
            © 2025 SafeBank. All rights reserved.
        </p>
        <p class=""> <!-- Increased link text size with fs-6 -->
            <a href="#" class="text-decoration-none mx-2">Privacy Policy</a> | <!-- Added mx-2 for horizontal spacing -->
            <a href="#" class="text-decoration-none mx-2">Terms & Conditions</a> |
            <a href="mailto:support@safebank.com" class="text-decoration-none mx-2">Contact Us</a>
        </p>
         <!-- Optional: Add another element to increase height further -->
         <!-- <p class="fs-6">Follow us on Social Media</p> -->
    </footer>

</body>
</html>
