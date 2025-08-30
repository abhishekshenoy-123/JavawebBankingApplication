<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Login</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    .LoginBackground {
        background-image: url('https://i.pinimg.com/736x/95/41/ea/9541eacc6e81e64d5b87742d5fb10854.jpg');
        background-repeat:no-repeat;
        background-position: center;
        background-size: cover;
        flex:1;
    }

    .card-custom-bg {
        background-image: url('https://i.pinimg.com/736x/61/1a/93/611a93781412968decbf8f552ac9f16d.jpg');
        background-repeat:no-repeat;
        background-position: center;
        background-size: cover;
    }

    #cardsize {
        max-width: 350px;
        width: 100%;
        border-radius: 15px;
        padding: 1.5rem !important; 
    }

    @media (max-width: 576px) {
      img[alt="Bank Logo"] {
        width: 46px;
        height:46px;
      }

      #cardsize {
        max-width: 300px;
        padding: 1rem !important;
      }

      .card-custom-bg form {
          font-size: 0.9rem;
      }
      .card-custom-bg h3 {
          font-size: 1.25rem;
      }
      .card-custom-bg label {
          font-size: 0.875rem;
      }
      footer > p {
          font-size:10px;
      }
    }
  </style>

  <script>
    window.onload = function() {
        const params = new URLSearchParams(window.location.search);
        const errorBox = document.getElementById("login-error");

        if (params.get("login") === "invalid") {
            errorBox.innerText = "Invalid email or password. Please try again.";
        } else if (params.get("login") === "locked") {
            errorBox.innerText = "Too many failed attempts. Try again later.";
        }
    };
  </script>

</head>
<body class="d-flex flex-column min-vh-100 LoginBackground">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light bg-info-subtle shadow p-2">
        <div class="container-fluid">
            <div class="d-flex align-items-center">
                <img src="https://i.pinimg.com/1200x/44/98/aa/4498aa1a32ab6c138b1b0b4d7f758f9c.jpg"
                     alt="Bank Logo" width="70" height="70" class="rounded-circle" />
                <div><h1 class="mt-2 fw-bold fs-3">SafeBank</h1></div>
            </div>
        </div>
    </nav>

    <!-- Main Login Form Card -->
    <div class="container-fluid flex-grow-1 d-flex justify-content-center align-items-center my-4 py-3">
        <div class="card card-custom-bg shadow border border-dark w-100" id="cardsize">
            <p id="login-error" style="color:red; text-align: center; margin-top: 5px; margin-bottom: 10px;"></p>

            <form class="w-100" action="LoginServlet" method="post" autocomplete="off">
                <%-- Handle role (preserve across redirect) --%>
                <%
                    String role = request.getParameter("role");
                    if (role == null) {
                        role = "";
                    }
                %>
                <input type="hidden" name="role" value="<%= role %>">

                <h3 class="text-center mb-4">Login</h3>

                <div class="mb-3">
                    <label for="Email" class="form-label fw-bold">Enter Email</label>
                    <input type="text" class="form-control form-control-sm" id="Email" name="email"
                           placeholder="Enter Email" autocomplete="new-email" required/>
                </div>

                <div class="mb-3">
                    <label for="password" class="form-label fw-bold">Enter Password</label>
                    <input type="password" class="form-control form-control-sm" id="password" name="password"
                           placeholder="Enter Password" autocomplete="new-password" required/>
                </div>

                <div class="form-check mb-4 ms-1 d-flex justify-content-between">
                    <a href="#" class="text-decoration-none">Forgot Password 🔒</a>
                </div>

                <div class="text-center">
                    <input type="submit" class="btn btn-info btn-sm rounded w-100 py-2" value="Login" />
                </div>
            </form>
        </div>
    </div>

    <!-- Footer -->
    <footer class="bg-info-subtle text-center p-4 mt-auto">
        <p class="mb-3 mt-3">© 2025 SafeBank. All rights reserved.</p>
        <p>
            <a href="#" class="mx-2 text-decoration-none">Privacy Policy</a> |
            <a href="#" class="mx-2 text-decoration-none">Terms & Conditions</a> |
            <a href="mailto:support@safebank.com" class="mx-2 text-decoration-none">Contact Us</a>
        </p>
    </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
