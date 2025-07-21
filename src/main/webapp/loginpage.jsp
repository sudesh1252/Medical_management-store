<%--
  Created by IntelliJ IDEA.
  User: Linux18
  Date: 7/16/2025
  Time: 2:12 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Responsive Login Page</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

  <style>
    body {
      background-image: url('images/loginpage2.jpg');
      background-size: cover;
      background-repeat: no-repeat;
      background-position: center;
      min-height: 100vh;
    }

    a {
      text-decoration: none;
    }

    #card {
      background: #fbfbfb;
      border-radius: 8px;
      box-shadow: 1px 2px 8px rgba(0, 0, 0, 0.65);
      padding: 30px;
      width: 100%;
      max-width: 360px;
      margin: 50px auto;
    }

    #card-title {
      text-align: center;
      font-weight: bold;
      font-size: 28px;
      margin-bottom: 10px;
    }

    .underline-title {
      background: linear-gradient(to right, #a6f77b, #2ec06f);
      height: 2px;
      width: 80px;
      margin: 0 auto 20px;
    }

    label {
      font-size: 14px;
      margin-top: 10px;
    }

    .form-content {
      border: none;
      border-bottom: 1px solid #ccc;
      background: transparent;
      outline: none;
      width: 100%;
      padding: 10px 0;
    }

    #forgot-pass {
      font-size: 12px;
      margin-top: 5px;
      color: #2dbd6e;
      text-align: right;
    }

    #submit-btn {
      background: linear-gradient(to right, #a6f77b, #2dbd6e);
      border: none;
      color: white;
      font-weight: bold;
      width: 100%;
      border-radius: 30px;
      padding: 10px;
      margin-top: 30px;
      box-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
    }

    #submit-btn:hover {
      box-shadow: 0 2px 18px #24c64f;
    }

    #signup {
      text-align: center;
      margin-top: 15px;
      font-size: 12px;
      color: #2dbd6e;
    }

    .toggle-btn {
      display: none;
      background: #2dbd6e;
      color: white;
      padding: 10px 20px;
      border: none;
      border-radius: 25px;
      margin: 20px auto 0;
    }

    @media (max-width: 768px) {
      .login-form {
        display: none;
      }

      .toggle-btn {
        display: block;
      }

      .img-fluid {
        margin: 20px 0;
        max-width: 300px;
      }
    }
  </style>
</head>

<body>

<div class="container-fluid d-flex align-items-center justify-content-center min-vh-100">
  <div class="row w-100 justify-content-center align-items-center flex-column-reverse flex-md-row">

    <!-- Form Toggle Button (Visible on small screens) -->
    <button class="toggle-btn" id="toggleLogin">Show Login Form</button>

    <!-- Login Form -->
    <div class="col-md-6 d-flex justify-content-center">
      <div class="login-form" id="loginForm">
        <div id="card">
          <div id="card-title">LOGIN</div>
          <div class="underline-title"></div>
          <form action="homepage.jsp" method="get" class="form">
            <label for="user-email">Email</label>
            <input id="user-email" class="form-content" type="email" name="email" required>

            <label for="user-password">Password</label>
            <input id="user-password" class="form-content" type="password" name="password" required>

            <a href="#"><div id="forgot-pass">Forgot password?</div></a>

            <input id="submit-btn" type="submit" value="LOGIN">
            <a href="#" id="signup">Don't have an account yet?</a>
          </form>
        </div>
      </div>
    </div>

    <!-- Image -->
    <div class="col-md-6 d-flex justify-content-center">
      <img src="images/doc1.jpg" class="img-fluid" alt="Login Image" style="max-height: 450px;">
    </div>

  </div>
</div>

<script>
  // JS for toggling form on small screens
  const toggleBtn = document.getElementById('toggleLogin');
  const loginForm = document.getElementById('loginForm');

  toggleBtn.addEventListener('click', () => {
    if (loginForm.style.display === "none" || loginForm.style.display === "") {
      loginForm.style.display = "block";
      toggleBtn.textContent = "Hide Login Form";
    } else {
      loginForm.style.display = "none";
      toggleBtn.textContent = "Show Login Form";
    }
  });
</script>

</body>
</html>
