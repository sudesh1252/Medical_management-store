<%@ page import="com.module.Promodule" %>
<%@ page import="com.connectiom.jdbc_connection" %>
<%@ page import="com.entity.managestockget" %>
<%@ page import="java.util.List" %><%-- Created by IntelliJ IDEA. User: Linux18 Date: 7/15/2025 Time: 3:49 PM To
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
  <title>Stock Information</title>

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
      padding: 80px 20px 20px;
      min-height: 100vh;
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

      body {
        /*padding: 30px;*/
        background-color: #f8f9fa;
      }

      /*.form-control {*/
      /*  max-width: 300px;*/
      /*  margin-bottom: 15px;*/
      /*}*/
    }
  </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-md shadow">
  <div class="container-fluid">
    <button id="toggleSidebar" class="btn d-md-none"><i class="bi bi-list"></i></button>
    <a class="navbar-brand" href="#"><img src="images/logo1.jpg" class="rounded" alt="Logo" /></a>
    <span class="navbar-text mx-auto d-none d-md-block fs-4 fw-bold text-dark">MEDICINE WEEKLY
                    REPORT</span>
  </div>
</nav>

<!-- Sidebar -->
<%@include file="sidebar.jsp" %>

<!-- Overlay for mobile -->
<div id="overlay"></div>

<!-- Main Content -->
<div class="main-content">
  <a href="report.jsp">
    <button type="reset" class="btn btn-outline-dark rounded-pill justify-content-start"
            style="margin-top: 50px;">🔙 BACK</button>
  </a>
  <div class="container-fluid">
    <!-- Top Buttons -->
    <!-- Put this search input above the table -->
    <div class="d-flex flex-wrap justify-content-between align-items-center mb-4 gap-2 mt-3">

      <div class="d-flex gap-2">

        <button class="btn btn-dark"><i class="bi bi-arrow-clockwise"></i> Refresh</button>
        <input type="text" id="searchBox" class="form-control" placeholder="Search..."
               style="max-width: 200px;">
      </div>

        <label for="startDate" class="form-label">Start Date:</label>
        <input type="date" class="form-control" id="startDate" style="max-width: 150px;" name="startDate">

        <label for="endDate" class="form-label">Date + 7 Days:</label>
        <input type="date" class="form-control" id="endDate" readonly style="max-width: 150px;" name="endDate">

<%--        <button type="submit" class="btn btn-warning px-4">SHOW</button>--%>



      <div class="d-flex gap-2">
        <a href="managestockform.jsp"><button class="btn btn-success"><i class="bi bi-plus-circle"></i>
          Add</button></a>
        <button id="downloadPdfBtn" class="btn btn-primary"><i class="bi bi-file-earmark-pdf"></i>
          Download PDF</button>
      </div>
    </div>

    <div id="reportTable" class="table-wrapper bg-white rounded shadow p-3">
      <!-- Table Section -->
      <div class="table-responsive">
        <table id="stockTable" class="table table-bordered table-hover text-center align-middle">
          <center>
            <h5 class="mb-3">MEDICINE WEEKLY REPORT TABLE</h5>
          </center>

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
          <% try { Promodule p3=new Promodule(jdbc_connection.getCon()); List<managestockget> al =
                  p3.displaysmanagestockinfo();
            int srNo = 1;
            for (managestockget p : al) {
          %>
          <tr>
            <td>
              <%= srNo++ %>
            </td>
            <td>
              <%= p.getMedicine_Name() %>
            </td>
            <td>
              <%= p.getBatch_No() %>
            </td>
            <td>
              <%= p.getExpiry_Date() %>
            </td>
            <td>
              <%= p.getQuantity() %>
            </td>
            <td>
              <%= p.getCompany_Name() %>
            </td>
            <td>
              <%= p.getMobile_Number() %>
            </td>
            <td>
              <%= p.getAmount() %>
            </td>
            <td>
              <a href="delete_data?id=<%= p.getId() %>" class="btn btn-danger btn-sm"
                 onclick="return confirm('Are you sure you want to delete this record?');">Delete</a>
            </td>
            <td>
              <a href="managestockupdate.jsp?id=<%= p.getId() %>" class="btn btn-primary btn-sm"
                 onclick="return confirm('Are you sure you want to update this record?');">update</a>
            </td>

          </tr>
          <% } } catch (Exception e) { e.printStackTrace(); } %>
          </tbody>

        </table>
      </div>
    </div>
  </div>
</div>

<!-- Scripts -->
<script>
  // Search box logic
  document.getElementById('searchBox').addEventListener('input', function () {
    const filter = this.value.toLowerCase();
    const table = document.getElementById('stockTable');
    const trs = table.tBodies[0].getElementsByTagName('tr');

    for (let tr of trs) {
      const cells = tr.getElementsByTagName('td');
      let match = false;

      // Check all columns except the last 2 (action columns)
      for (let i = 0; i < cells.length - 2; i++) {
        if (cells[i].textContent.toLowerCase().includes(filter)) {
          match = true;
          break;
        }
      }

      tr.style.display = match ? '' : 'none';
    }
  });

  // PDF generation excluding Action columns
  document.getElementById('downloadPdfBtn').addEventListener('click', function () {
    const { jsPDF } = window.jspdf;

    const doc = new jsPDF('l', 'pt', 'a4'); // landscape

    const table = document.getElementById('stockTable');

    // Extract headers except last 2 columns
    const headers = [];
    table.querySelectorAll('thead tr th').forEach((th, index, arr) => {
      if (index < arr.length - 2) headers.push(th.textContent.trim());
    });

    // Extract rows data except last 2 columns
    const data = [];
    table.querySelectorAll('tbody tr').forEach(tr => {
      const rowData = [];
      tr.querySelectorAll('td').forEach((td, i, cells) => {
        if (i < cells.length - 2) {
          rowData.push(td.textContent.trim());
        }
      });
      data.push(rowData);
    });

    doc.autoTable({
      head: [headers],
      body: data,
      startY: 20,
      styles: { fontSize: 10 },
      headStyles: { fillColor: [37, 192, 240] }, // match your table header color
      margin: { left: 20, right: 20 },
    });

    doc.save("Medicine_Weekly_Report.pdf");
  });



  const startDateInput = document.getElementById("startDate");
  const endDateInput = document.getElementById("endDate");

  startDateInput.addEventListener("change", function () {
    const startDate = new Date(this.value);
    if (isNaN(startDate)) return;

    const endDate = new Date(startDate);
    endDate.setDate(endDate.getDate() + 7);

    const year = endDate.getFullYear();
    const month = String(endDate.getMonth() + 1).padStart(2, '0');
    const day = String(endDate.getDate()).padStart(2, '0');

    endDateInput.value = `${year}-${month}-${day}`;
  });
</script>

</body>

</html>