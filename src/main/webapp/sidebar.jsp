<%--
  Created by IntelliJ IDEA.
  User: Linux18
  Date: 7/16/2025
  Time: 2:20 PM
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

    /*.main-content {*/
    /*  margin-left: 250px;*/
    /*  padding: 80px 20px 20px 20px;*/
    /*  min-height: 100vh;*/
    /*  transition: margin-left 0.3s ease-in-out;*/
    /*}*/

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

<%--<!-- Navbar -->--%>
<%--<nav class="navbar navbar-expand-md shadow">--%>
<%--  <div class="container-fluid">--%>
<%--    <button id="toggleSidebar" class="btn d-md-none"><i class="bi bi-list"></i></button>--%>
<%--    <a class="navbar-brand" href="#"><img  src="images/logo1.jpg" class="rounded" alt="Logo"/></a>--%>
<%--    <span class="navbar-text mx-auto d-none d-md-block fs-4 fw-bold text-dark">LIST OF STOCK MEDICINE</span>--%>
<%--  </div>--%>
<%--</nav>--%>

<!-- Sidebar -->
<div class="sidebar" id="sidebar">
  <ul class="nav flex-column">
    <li class="nav-item"><a class="nav-link " href="homepage.jsp"><i class="bi bi-house me-2"></i> HOME</a></li>
    <li class="nav-item"><a class="nav-link " href="dashbord.jsp"><i class="bi bi-speedometer2 me-2"></i> DASHBOARD</a></li>
    <li class="nav-item"><a class="nav-link" href="medicine.jsp"><i class="bi bi-capsule me-2"></i> MEDICINE</a></li>
    <li class="nav-item"><a class="nav-link" href="managestock.jsp"><i class="bi bi-box-seam me-2"></i> MANAGE STOCK</a></li>
    <li class="nav-item"><a class="nav-link" href="report.jsp"><i class="bi bi-file-earmark-text me-2"></i> REPORT</a></li>
    <li class="nav-item"><a class="nav-link" href="onlinesale.jsp"><i class="bi bi-cart-check me-2"></i> ONLINE SALE</a></li>
    <li class="nav-item"><a class="nav-link" href="onlinebuy.jsp"><i class="bi bi-cart-plus me-2"></i> ONLINE BUY</a></li>
    <li class="nav-item"><a class="nav-link" href="bill.jsp"><i class="bi bi-receipt me-2"></i> BILL</a></li>
    <li class="nav-item"><a class="nav-link" href="loginpage.jsp"><i class="bi bi-box-arrow-right me-2"></i> LOGOUT</a></li>
  </ul>
</div>
