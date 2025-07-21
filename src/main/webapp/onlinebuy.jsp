<%@ page import="com.module.Promodule" %>
<%@ page import="java.util.List" %>
<%@ page import="com.connectiom.jdbc_connection" %>
<%@ page import="com.entity.buyget" %>
<%--
  Created by IntelliJ IDEA.
  User: Linux18
  Date: 7/15/2025
  Time: 10:29 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Medicine Buy</title>

    <!-- Bootstrap & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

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
            padding: 80px 20px;
            transition: all 0.3s ease;
        }

        .form-container {
            background-color: #ffe4e1;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
            max-width: 700px;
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
        <span class="navbar-text mx-auto d-none d-md-block fs-4 fw-bold text-dark">ONLINE MEDICINE BUY</span>
    </div>
</nav>

<!-- Sidebar -->
<%@include file="sidebar.jsp"%>

<!-- Overlay for small screens -->
<div id="overlay"></div>

<!-- Main Content -->
<div class="main-content">
    <h1 class="text-center mb-4 fw-bold">Medicine Buy</h1>
    <div class="form-container">
        <form action="getbuyinfo" method="post">
            <div class="mb-3">
                <label class="form-label">Supplier Name</label>
                <input type="text" class="form-control" placeholder="Enter supplier name" name="Supplier_Name">
            </div>
            <div class="mb-3">
                <label class="form-label">Mobile Number</label>
                <input type="tel" class="form-control" placeholder="Enter mobile number" name="Mobile_Number">
            </div>
            <div class="mb-3">
                <label class="form-label">Email</label>
                <input type="email" class="form-control" placeholder="Enter email" name="Email">
            </div>
            <div class="mb-3">
                <label class="form-label">Age</label>
                <input type="number" class="form-control" placeholder="Enter age" name="Age">
            </div>
            <div class="mb-3">
                <label class="form-label">Supplier Address</label>
                <textarea class="form-control" rows="2" placeholder="Enter address" name="Supplier_Address"></textarea>
            </div>
            <div class="mb-3">
                <label class="form-label">Medicine Name</label>
                <input type="text" class="form-control" placeholder="Enter medicine name" name="Medicine_Name">
            </div>
            <div class="mb-3">
                <label class="form-label">Batch No</label>
                <input type="text" class="form-control" placeholder="Enter batch number" name="Batch_No">
            </div>
            <div class="mb-3">
                <label class="form-label"> Date</label>
                <input type="date" class="form-control" placeholder="Enter batch date" name="Date">
            </div>
            <div class="mb-3">
                <label class="form-label">Quantity</label>
                <input type="number" class="form-control" placeholder="Enter quantity" name="Quantity">
            </div>
            <div class="mb-3">
                <label class="form-label">Total Amount</label>
                <input type="number" class="form-control" placeholder="Enter total amount" name="Total_Amount">
            </div>
            <div class="mb-3">
                <label class="form-label">Payment Method (Online/Offline)</label>
                <input type="text" class="form-control" placeholder="Enter payment method" name="Payment_Method">

            </div>
            <div class="text-center">
                <button type="submit" class="btn btn-warning px-4">Proceed to Pay</button>
            </div>
        </form>
    </div>
</div>

<!-- JS for Sidebar Toggle -->
<script>
    const toggleBtn = document.getElementById("toggleSidebar");
    const sidebar = document.getElementById("sidebar");
    const overlay = document.getElementById("overlay");

    toggleBtn.addEventListener("click", () => {
        sidebar.classList.toggle("active");
        overlay.classList.toggle("active");
    });

    overlay.addEventListener("click", () => {
        sidebar.classList.remove("active");
        overlay.classList.remove("active");
    });
</script>

</body>
</html>
