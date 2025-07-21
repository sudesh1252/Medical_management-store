<%--
  Created by IntelliJ IDEA.
  User: Linux18
  Date: 7/17/2025
  Time: 2:49 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.module.Promodule" %>
<%@ page import="java.util.List" %>
<%@ page import="com.connectiom.jdbc_connection" %>
<%@ page import="com.entity.saleget" %>
<%@ page import="com.entity.managestockget" %>
<%--
  Created by IntelliJ IDEA.
  User: Linux18
  Date: 7/15/2025
  Time: 2:39 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Stock Medicine Dashboard</title>

  <!-- Bootstrap & Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"/>

  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background-color: #f1f1f1;
      overflow-x: hidden;
    }

    .navbar {
      position: fixed;
      width: 100%;
      z-index: 1050;
      background-color: #25c0f0 !important;
    }

    .navbar-brand img {
      width: 50px;
      height: 50px;
    }

    #toggleSidebar {
      display: none;
      font-size: 1.8rem;
      background: none;
      border: none;
      color: white;
    }

    .sidebar {
      width: 250px;
      height: 100vh;
      position: fixed;
      top: 56px;
      left: 0;
      background-color: #25c0f0;
      transition: all 0.3s ease-in-out;
      z-index: 1040;
      padding-top: 20px;
    }

    .sidebar .nav-link {
      color: #000;
      padding: 15px 20px;
      font-weight: 500;
    }

    .sidebar .nav-link:hover,
    .sidebar .nav-link.active {
      background: rgba(0, 0, 0, 0.1);
      color: #fff;
    }

    .main-content {
      margin-left: 250px;
      padding: 80px 20px 20px 20px;
      min-height: 100vh;
      transition: margin-left 0.3s ease-in-out;
    }

    .form-container {
      background-color: #ffe4e1;
      padding: 30px;
      border-radius: 20px;
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
      max-width: 600px;
      margin: auto;
    }
    .dashboard-card {
      border-radius: 10px;
      padding: 20px;
      height: 160px;
      text-align: center;
      color: white;
    }

    .dashboard-card h4 {
      margin-top: 20px;
      font-weight: bold;
    }

    .dashboard-card p {
      font-size: 1.5rem;
      margin: 10px 0 0;
    }

    /* Responsive */
    @media (max-width: 991.98px) {
      .sidebar {
        left: -250px;
      }

      .sidebar.active {
        left: 0;
      }

      .main-content {
        margin-left: 0;
      }

      #toggleSidebar {
        display: inline-block;
      }

      #overlay {
        display: none;
        position: fixed;
        top: 56px;
        left: 0;
        width: 100%;
        height: calc(100% - 56px);
        background-color: rgba(0, 0, 0, 0.4);
        z-index: 1035;
      }

      #overlay.active {
        display: block;
      }
    }
  </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-md shadow">
  <div class="container-fluid">
    <button id="toggleSidebar" class="btn d-md-none"><i class="bi bi-list"></i></button>
    <a class="navbar-brand" href="#"><img src="images/logo1.jpg" class="rounded" alt="Logo"/></a>
    <span class="navbar-text mx-auto d-none d-md-block fs-4 fw-bold text-dark">ADD MEDICINES</span>
  </div>
</nav>

<!-- Sidebar -->
<%@include file="sidebar.jsp"%>

<!-- Overlay for small screen -->
<div id="overlay"></div>

<!-- Main Content -->
<div class="main-content">





  <div class="container">
    <a href="managestock.jsp">
      <button type="reset" class="btn btn-outline-dark rounded-pill justify-content-start" style="margin-top: 50px;">🔙 BACK</button>
    </a>


    <div class="form-container" style="margin-top: 50px;">
      <h2 class="form-title">Medicine Entry Form</h2>
      <%
        try {


          int id=Integer.parseInt(request.getParameter("id"));
          Promodule p=new Promodule(jdbc_connection.getCon());
          List<managestockget> al=p.checkmanagestockid(id);
          for (managestockget r:al){
      %>
      <form action="Updatemanagestock" method="post">
        <div class="mb-3">
          <input type="hidden" class="form-control" id="medId" value="<%=r.getId()%>"  placeholder="Enter Medicine name" name="Id" required>

          <label for="medName" class="form-label">Medicine Name:</label>
          <input type="text" class="form-control" id="medName" value=" <%=r.getMedicine_Name()%>" placeholder="Enter Medicine name" name="Medicine_Name" required>
        </div>

        <div class="mb-3">
          <label for="batchNo" class="form-label">Batch No:</label>
          <input type="text" class="form-control" value="<%=r.getBatch_No()%>" id="batchNo" placeholder="Enter Batch no here" name="Batch_No" required>
        </div>

        <div class="mb-3">
          <label for="batchNo" class="form-label">Expiry Date:</label>
          <input type="date" class="form-control" value="<%=r.getExpiry_Date()%>" id="date" name="Expiry_Date" required>
        </div>

        <div class="mb-3">
          <label for="quantity" class="form-label">Quantity:</label>
          <input type="number" class="form-control" value="<%=r.getQuantity()%>" id="quantity" placeholder="Enter quantity here" name="Quantity" min="1" required>
        </div>

        <div class="mb-3">
          <label for="company" class="form-label">Company Name:</label>
          <input type="text" class="form-control" value="<%=r.getCompany_Name()%>" id="company" placeholder="Enter Company Name" name="Company_Name" required>
        </div>

        <div class="mb-3">
          <label for="mobile" class="form-label">Mobile Number:</label>
          <input type="tel" class="form-control" value="<%=r.getMobile_Number()%>" id="mobile" placeholder="Enter mobile number" name="Mobile_Number" pattern="[0-9]{10}" required>
        </div>

        <div class="mb-3">
          <label for="amount" class="form-label">Amount:</label>
          <input type="number" class="form-control" value="<%=r.getAmount()%>" id="amount" placeholder="Enter Amount here" name="Amount" min="1" required>
        </div>

        <div class="form-check mb-3">
          <input class="form-check-input" type="checkbox" name="remember" id="remember">
          <label class="form-check-label" for="remember">
            Remember me
          </label>
        </div>

        <button type="submit" class="btn btn-primary w-100">Add Medicine</button>
      </form>
      <%}
      }catch (Exception e){
        e.printStackTrace();
      }
      %>
    </div>
  </div>
</div>

<!-- Sidebar Toggle Script -->
<script>
  const sidebar = document.getElementById('sidebar');
  const toggleBtn = document.getElementById('toggleSidebar');
  const overlay = document.getElementById('overlay');

  toggleBtn.addEventListener('click', () => {
    sidebar.classList.toggle('active');
    overlay.classList.toggle('active');
  });

  overlay.addEventListener('click', () => {
    sidebar.classList.remove('active');
    overlay.classList.remove('active');
  });
</script>

</body>
</html>
