<%--
  Created by IntelliJ IDEA.
  User: Linux18
  Date: 7/15/2025
  Time: 12:02 PM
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
            padding: 80px 20px 20px;
            background-size: cover;
            min-height: 100vh;
            text-align: center;
        }

        .report-card {
            background: #fff;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            max-width: 600px;
            margin: 50px auto;
        }

        .report-card h1 {
            font-size: 32px;
            margin-bottom: 30px;
        }

        .report-card a {
            text-decoration: none;
        }

        .report-card button {
            width: 100%;
            font-size: 20px;
            margin-bottom: 20px;
        }

        /* Overlay for mobile */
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
        <span class="navbar-text mx-auto d-none d-md-block fs-4 fw-bold text-dark">REPORT</span>
    </div>
</nav>

<!-- Sidebar -->
<%@include file="sidebar.jsp"%>

<!-- Overlay for small screens -->
<div id="overlay"></div>

<!-- Main Content -->
<div class="main-content">
    <!-- Weekly -->
    <div class="report-card">
        <h1 class="text-center">WEEKLY REPORT</h1>
        <a href="medicinereport.jsp"><button class="btn btn-outline-info">MEDICINE WEEKLY REPORT</button></a>
        <a href="customerreport.jsp"><button class="btn btn-outline-info">CUSTOMER WEEKLY REPORT</button></a>
        <a href="SUPPLIERREPORT.jsp"><button class="btn btn-outline-info">SUPPLIER WEEKLY REPORT</button></a>
    </div>

    <!-- Monthly -->
    <div class="report-card">
        <h1 class="text-center">MONTHLY REPORT</h1>
        <a href="monthly_repoot.jsp"><button class="btn btn-outline-info">MEDICINE MONTHLY REPORT</button></a>
        <a href="customer_monthly.jsp"><button class="btn btn-outline-info">CUSTOMER MONTHLY REPORT</button></a>
        <a href="supplire_monthly.jsp"><button class="btn btn-outline-info">SUPPLIER MONTHLY REPORT</button></a>
    </div>

    <!-- Yearly -->
    <div class="report-card">
        <h1 class="text-center">YEARLY REPORT</h1>
        <a href="me_yearly.jsp"><button class="btn btn-outline-info">MEDICINE YEARLY REPORT</button></a>
        <a href="cust_yearly.jsp"><button class="btn btn-outline-info">CUSTOMER YEARLY REPORT</button></a>
        <a href="suppli_yearly.jsp"><button class="btn btn-outline-info">SUPPLIER YEARLY REPORT</button></a>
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
