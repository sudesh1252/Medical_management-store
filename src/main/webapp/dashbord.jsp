<%@ page import="com.module.Promodule" %>
<%@ page import="com.connectiom.jdbc_connection" %>
<%@ page import="com.entity.managestockget" %>
<%@ page import="java.util.List" %><%--
  Created by IntelliJ IDEA.
  User: Linux18
  Date: 7/16/2025
  Time: 10:22 AM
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

      /* Two-Tone Gradient Card with Hover */
      .dashboard-card.first-column {
        background: linear-gradient(135deg, #ff6b6b, #f06595); /* Pink gradient */
      }

      .dashboard-card {
        border-radius: 16px;
        padding: 20px;
        color: #fff;
        background: linear-gradient(135deg, #25c0f0, #0d6efd); /* Sky blue to dark blue */
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        box-shadow: 0 8px 16px rgba(0, 0, 0, 0.15);
        position: relative;
        overflow: hidden;
      }

      .dashboard-card:hover {
        transform: translateY(-10px);
        box-shadow: 0 12px 25px rgba(0, 0, 0, 0.25);
      }

      /* Thicker & Stylish HR Line */
      .dashboard-card hr {
        height: 5px;
        opacity: 1;
        border: none;
        background: #ffffffbb;
        border-radius: 4px;
      }

      /* Number Styling */
      .dashboard-card p {
        font-size: 2.2rem;
        font-weight: bold;
        margin: 10px 0 0;
      }

      .dashboard-card h4 {
        font-weight: 600;
        font-size: 1.2rem;
        display: flex;
        align-items: center;
        gap: 8px;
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
    <span class="navbar-text mx-auto d-none d-md-block fs-4 fw-bold text-dark">LIST OF STOCK MEDICINE</span>
  </div>
</nav>

<!-- Sidebar -->
<%@include file="sidebar.jsp"%>

<!-- Overlay for small screen -->
<div id="overlay"></div>

<!-- Main Content -->
<div class="main-content">
  <!-- Stylish Summary Cards with 2 Colors and Thicker HR -->
  <div class="row g-4 mb-4">
    <div class="col-sm-6 col-lg-3">
      <div class="dashboard-card first-column" style="background: linear-gradient(135deg, #92ac98, #6bf72b);">
        <h4><i class="bi bi-check-circle-fill text-white"></i> In Stock</h4>
        <hr>
        <%
          try {
            Promodule p2 = new Promodule(jdbc_connection.getCon());
            int stockCount = p2.Ins_tockCount();
        %>
        <p aria-valuemax="<%= stockCount %>"><%= stockCount %></p>
        <%
          } catch (Exception e) {
            e.printStackTrace();
          }
        %>
      </div>
    </div>


    <div class="col-sm-6 col-lg-3">
      <div class="dashboard-card" style="background: linear-gradient(135deg, #f0932b, #e84118);">
        <h4><i class="bi bi-x-circle-fill text-white"></i> Out of Stock</h4>
        <hr>
        <p>382</p>
      </div>
    </div>

    <div class="col-sm-6 col-lg-3">
      <div class="dashboard-card" style="background: linear-gradient(135deg, #6c5ce7, #341f97);">
        <h4><i class="bi bi-bag-plus-fill text-white"></i> Total Purchased</h4>
        <hr>
        <%
          try {
            Promodule p2 = new Promodule(jdbc_connection.getCon());
            int totalPurchased = p2.Total_Purchased();  // Updated method
        %>
        <p aria-valuemax="<%= totalPurchased %>"><%= totalPurchased %></p>
        <%
          } catch (Exception e) {
            e.printStackTrace();
          }
        %>
      </div>
    </div>

    <div class="col-sm-6 col-lg-3">
      <div class="dashboard-card" style="background: linear-gradient(135deg, #00b894, #00cec9);">
        <h4><i class="bi bi-bag-check-fill text-white"></i> Total Sold</h4>
        <hr>
        <%
          try {
            Promodule p2 = new Promodule(jdbc_connection.getCon());
            int totalSold = p2.Total_Sold();  // Updated method
        %>
        <p aria-valuemax="<%= totalSold %>"><%= totalSold %></p>
        <%
          } catch (Exception e) {
            e.printStackTrace();
          }
        %>
      </div>
    </div>
  </div>


    <!-- Table Heading -->
    <div class="text-center my-4">
      <h4 class="bg-info text-white py-2 rounded">List of Stock Medicine</h4>
    </div>

    <!-- Medicine Table -->
    <div class="table-responsive">
      <table class="table table-bordered table-striped bg-white shadow text-center">
        <thead class="table-info">
        <tr>
          <th>SR.NO</th>
          <th>MEDICINE NAME</th>
          <th>BATCH NO</th>
          <th>EXPIRY DATE</th>
          <th>QUANTITY</th>
          <th>COMPANY NAME</th>
          <th>MOBILE NO</th>
          <th>AMOUNT</th>
          <th colspan="2">ACTION</th>
        </tr>
        </thead>
        <tbody>
          <%
          try {
            Promodule p4 = new Promodule(jdbc_connection.getCon());
            List<managestockget> al = p4.displaysmanagestockinfo();
            int srNo = 1;
            for (managestockget p : al) {
        %>
        <tr>
          <td><%= srNo++ %></td>
          <td><%= p.getMedicine_Name() %></td>
          <td><%= p.getBatch_No() %></td>
          <td><%= p.getExpiry_Date() %></td>
          <td><%= p.getQuantity() %></td>
          <td><%= p.getCompany_Name() %></td>
          <td><%= p.getMobile_Number() %></td>
          <td><%= p.getAmount() %></td>
          <td>
            <a href="delete_data?id=<%= p.getId() %>" class="btn btn-danger btn-sm" onclick="return confirm('Are you sure you want to delete this record?');">Delete</a>
          </td>
          <td>
            <a href="managestockupdate.jsp?id=<%= p.getId() %>" class="btn btn-primary btn-sm" onclick="return confirm('Are you sure you want to update this record?');">update</a>
          </td>
        </tr>
          <%
            }
          } catch (Exception e) {
            e.printStackTrace();
          }
        %>
      </table>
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
