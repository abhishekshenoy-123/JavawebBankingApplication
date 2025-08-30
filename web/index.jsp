<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Banking Application</title>
  <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
    rel="stylesheet"
  />
  <style>
    #heading {
      font-weight: bold;
      font-size: 36px;
    }
    .card-title {
      font-weight: bold;
      font-size: 24px;
    }
    img[alt="Bank Logo"]
        {
            width:70px;
            height:70px;
        }
    #body {
      background-color: #e5f6fd;
      background-image: url('https://i.pinimg.com/736x/95/41/ea/9541eacc6e81e64d5b87742d5fb10854.jpg');
      background-repeat: no-repeat;
      background-size: cover;
      background-position: center;
    }
    .card-img-top {
      height: auto;
      width: 100%;
      max-width: 200px;
      object-fit: cover;
    }
    .card {
      transition: transform 0.3s ease, background-color 0.3s ease;
      background-color: #e0f7fa;
      cursor: pointer;
    }
    .card:hover {
      transform: scale(1.1);
      background-color: #cff4fc;
    }
    footer{
        margin-top:250px; 
    }
    
    
    @media (max-width: 991.98px) {
      .card {
        width: 230px;
      }
      img[alt="Bank Logo"]
        {
            width:48px;
            height:48px;
        }
        footer>p{
            font-size: 10px;
        }
    }
    
  </style>
</head>
<body id="body">
  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-light bg-info-subtle shadow p-2 ">
    <div class="container-fluid">
      <div class="d-flex align-items-center">
        <img
          src="https://i.pinimg.com/1200x/44/98/aa/4498aa1a32ab6c138b1b0b4d7f758f9c.jpg"
          alt="Bank Logo"
          class=" rounded-circle"
        />
        <h1 id="heading" class="mt-2 fs-3">SafeBank</h1>
      </div>
    </div>
  </nav>

  <!-- Cards Section -->
  <div class="container py-5 mt-5 ">
    <div class="row g-4 justify-content-center">

      <!-- Admin Card -->
      <div class="col-12 col-md-4 d-flex justify-content-center">
        <form action="login.jsp" method="get">
          <input type="hidden" name="role" value="Admin" />
          <button type="submit" class="card shadow text-center p-3 border-0 bg-transparent">
            <img
              src="https://i.pinimg.com/736x/9b/d4/03/9bd403f16ddd7c2149efea4e4ec17656.jpg"
              class="card-img-top mx-auto border border-warning rounded-circle shadow"
              alt="Admin"
            />
            <div class="card-body">
              <h5 class="card-title">Admin</h5>
            </div>
          </button>
        </form>
      </div>

      <!-- Manager Card -->
      <div class="col-12 col-md-4 d-flex justify-content-center">
        <form action="login.jsp" method="get">
          <input type="hidden" name="role" value="Manager" />
          <button type="submit" class="card shadow text-center p-3 border-0 bg-transparent">
            <img
              src="https://i.pinimg.com/736x/49/c1/f4/49c1f4a121ba04379e7278ac673eb159.jpg"
              class="card-img-top mx-auto border border-warning rounded-circle shadow"
              alt="Manager"
            />
            <div class="card-body">
              <h5 class="card-title">Manager</h5>
            </div>
          </button>
        </form>
      </div>

      <!-- Customer Card -->
      <div class="col-12 col-md-4 d-flex justify-content-center">
        <form action="login.jsp" method="get">
<!--           form data into url parameters -->
          <input type="hidden" name="role" value="Customer" />
          <button type="submit" class="card shadow text-center p-3 border-0 bg-transparent">
            <img
              src="https://i.pinimg.com/1200x/b7/f4/46/b7f4466bf419706c102ed1a9ada7e0ae.jpg"
              class="card-img-top mx-auto border border-warning rounded-circle shadow"
              alt="Customer"
            />
            <div class="card-body">
              <h5 class="card-title">Customer</h5>
            </div>
          </button>
        </form>
      </div>

    </div>
  </div>

  <!-- Footer -->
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

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
