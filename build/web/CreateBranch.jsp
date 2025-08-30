<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Create Branch</title>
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
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>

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
                <!--                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#buttonMenu"
                                        aria-controls="buttonMenu" aria-expanded="false" aria-label="Toggle navigation">
                                    <span class="navbar-toggler-icon"></span>
                                </button>-->

                <!-- Right: Collapsible Button Menu -->
                <div class="collapse navbar-collapse justify-content-end" id="buttonMenu">
                    <form action="LogoutServlet" method="post" class="d-inline">
                        <a href="AdminDashboard.jsp" class="btn custom-btn-logout fw-bold me-2">
                            &#8592; Back
                        </a>
                        <input type="submit" class="btn custom-btn-logout fw-bold " value="Logout"/>
                    </form>
                </div>


                <div class="d-flex align-items-center">

                    <div class="dropdown d-lg-none">
                        <button class="btn btn-outline-dark dropdown-toggle" type="button" id="hamburgerMenu" data-bs-toggle="dropdown" aria-expanded="false">
                            ☰
                        </button>
                        <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="hamburgerMenu">
                            <li>
                                <a class="dropdown-item fw-bold" href="AdminDashboard.jsp">&#8592; Back</a>
                            </li>
                            <li>
                                <form action="LogoutServlet" method="post">
                                    <button type="submit" class="dropdown-item text-danger fw-bold">Logout</button>
                                </form>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </nav>

        <!-- Branch Creation Form Card -->
        <div class="container my-5">
            <div class="card card-custom p-4">
                <%
                    String msg = (String) session.getAttribute("msg");
                    if (msg != null) {
                        String alertClass = msg.toLowerCase().contains("succes") ? "alert-success" : "alert-danger";
                %>
                <div class="alert <%= alertClass%>"><%= msg%></div>
                <%
                        session.removeAttribute("msg");
                    }
                %>
                <p style="color:green;">
                    <%= session.getAttribute("msg") != null ? session.getAttribute("msg") : ""%>
                </p>
                <h2 class="text-center mb-4">Create New Branch</h2>
                <form action="AddBranchServlet" method="post">
                    <div class="mb-3">
                        <label for="branchName" class="form-label">Branch Name</label>
                        <input type="text" class="form-control" id="branchName" name="BranchName" required>
                    </div>
                    <div class="mb-3">
                        <label for="branchId" class="form-label">Branch ID</label>
                        <input type="text" class="form-control" id="branchId" name="BranchID" required>
                    </div>
                    <div class="mb-3">
                        <label for="branchLocation" class="form-label">Branch Location</label>
                        <input type="text" class="form-control" id="branchLocation" name="BranchLocation" required>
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
                    <a href="#" class="text-decoration-none mx-2">Privacy Policy</a> 
                    <a href="#" class="text-decoration-none mx-2">Terms & Conditions</a> 
                    <a href="mailto:support@safebank.com" class="text-decoration-none mx-2">Contact Us</a>
                </p>
            </footer>
        </div>

    </body>
</html>
