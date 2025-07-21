<%@ page import="com.module.Promodule" %>
<%@ page import="com.connectiom.jdbc_connection" %>
<%@ page import="com.entity.buyget" %>
<%@ page import="java.util.List" %><%-- Created by IntelliJ IDEA. User: Linux18 Date: 7/16/2025 Time: 2:01 PM To
          change this template use File | Settings | File Templates. --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">

<head>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
  <script src="https://cdnjs.cloudflare.com/ajax/libs/html2canvas/1.4.1/html2canvas.min.js"></script>
  <script
          src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.28/jspdf.plugin.autotable.min.js"></script>

  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Supplier Weekly Report</title>

  <!-- Bootstrap CSS & Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"
        rel="stylesheet" />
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
    }
  </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-md shadow">
  <div class="container-fluid">
    <button id="toggleSidebar" class="btn d-md-none"><i class="bi bi-list"></i></button>
    <a class="navbar-brand" href="#"><img src="images/logo1.jpg" class="rounded" alt="Logo" /></a>
    <span class="navbar-text mx-auto d-none d-md-block fs-4 fw-bold text-dark">SUPPLIER WEEKLY
                    REPORT</span>
  </div>
</nav>

<!-- Sidebar -->
<%@include file="sidebar.jsp" %>

<!-- Overlay for small screen -->
<div id="overlay"></div>

<!-- Main Content -->
<div class="main-content">
  <a href="report.jsp">
    <button type="reset" class="btn btn-outline-dark rounded-pill justify-content-start"
            style="margin-top: 50px;">🔙 BACK</button>
  </a>
  <div class="d-flex justify-content-end flex-wrap gap-2 mb-3">
    <input type="text" id="searchBox" class="form-control" placeholder="Search..."
           style="max-width: 200px;">
    <button type="reset" class="btn btn-dark rounded-pill">Refresh</button>
    <button type="button" class="btn btn-danger rounded-pill">Download PDF</button>
  </div>

  <div id="reportTable" class="table-wrapper bg-white rounded shadow p-3">
    <div>
      <center>
        <h5 class="mb-3">SUPPLIER WEEKLY REPORT TABLE</h5>
      </center>
      <div class="table-responsive">
        <table class="table table-bordered table-striped text-center">
          <thead class="table-info">
          <tr>
            <th>SR.NO</th>
            <th>SUPPLIER NAME</th>
            <th>MOBILE NO</th>
            <th>E-MAIL</th>
            <th>AGE</th>
            <th>Supplier ADDRESS</th>
            <th>MEDICINE NAMES</th>
            <th>BATCH NO</th>
            <th>Date</th>
            <th>QUANTITY</th>
            <th>TOTAL</th>
            <th>PAYMENT METHOD</th>
            <th colspan="2">Action</th>
          </tr>
          </thead>
          <% try { Promodule p2=new Promodule(jdbc_connection.getCon()); List<buyget> al =
                  p2.displaysbuyinfo();
            for (buyget p : al) {
          %>
          <tbody>

          <tr>
            <td>
              <%= p.getId()%>
            </td>
            <td>
              <%= p.getSupplier_Name() %>
            </td>
            <td>
              <%= p.getMobile_Number() %>
            </td>
            <td>
              <%= p.getEmail() %>
            </td>
            <td>
              <%= p.getAge() %>
            </td>
            <td>
              <%= p.getSupplier_Address() %>
            </td>
            <td>
              <%= p.getMedicine_Name() %>
            </td>
            <td>
              <%= p.getBatch_No() %>
            </td>
            <td>
              <%= p.getDate() %>
            </td>
            <td>
              <%= p.getQuantity() %>
            </td>
            <td>
              <%= p.getTotal_Amount() %>
            </td>
            <td>
              <%= p.getPayment_Method() %>
            </td>


            <td class="no-print">
              <a href="delete_data?id=<%= p.getId() %>" class="btn btn-danger btn-sm"
                 onclick="return confirm('Are you sure you want to delete this record?');">Delete</a>
            </td>
            <td>
              <a href="SupplierreportUpdate..jsp?id=<%= p.getId() %>" class="btn btn-primary btn-sm"
                 onclick="return confirm('Are you sure you want to update this record?');">update</a>
            </td>
          </tr>

          </tbody>
          <%} } catch (Exception e) { e.printStackTrace(); } %>
        </table>
      </div>
    </div>
  </div>
</div>
<!-- Bootstrap JS & Sidebar Toggle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
  document.getElementById('toggleSidebar').addEventListener('click', function () {
    document.getElementById('sidebar').classList.toggle('active');
  });
</script>

<script>
  document.querySelector('.btn.btn-danger.rounded-pill').addEventListener('click', function () {
    const { jsPDF } = window.jspdf;

    const element = document.getElementById("reportTable");

    html2canvas(element, { scale: 2 }).then(canvas => {
      const imgData = canvas.toDataURL("image/png");
      const pdf = new jsPDF('l', 'pt', 'a4'); // landscape mode

      const imgProps = pdf.getImageProperties(imgData);
      const pdfWidth = pdf.internal.pageSize.getWidth();
      const pdfHeight = (imgProps.height * pdfWidth) / imgProps.width;



      pdf.addImage(imgData, 'PNG', 20, 20, pdfWidth - 40, pdfHeight);
      pdf.save("Supplier_Weekly_Report.pdf");
    });
  });
</script>


</body>

</html>