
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

    .form-card {
      background: #fff;
      padding: 30px;
      border-radius: 20px;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
      width: 100%;
      max-width: 600px;
      margin: 20px;
    }

    .form-card h2 {
      font-weight: bold;
      margin-bottom: 25px;
      color: #2e7d32;
    }

    @media (max-width: 991.98px) {
      .sidebar {
        left: -250px;
      }

      .sidebar.active {
        left: 0;
      }

      .main-content {
        margin-left: 0;
        padding: 80px 15px;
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
<br><br>
  <a href="medicine.jsp">
    <button type="reset" class="btn btn-outline-dark rounded-pill mb-4">BACK</button>
  </a>

  <div class="container d-flex justify-content-center align-items-center" style="min-height: 80vh;">
    <div class="form-card col-12 col-md-8 col-lg-6">
      <h2>Add Medicine</h2>
      <form>
        <div class="mb-3">
          <label for="medicineimg" class="form-label">Medicine Image</label>
          <input type="file" class="form-control" id="medicineimg" required>
        </div>

        <div class="mb-3">
          <label for="medicineName" class="form-label">Medicine Name</label>
          <input type="text" class="form-control" id="medicineName" placeholder="Enter medicine name" required>
        </div>

        <div class="mb-3">
          <label for="medicinelink" class="form-label">Medicine Link</label>
          <input type="url" class="form-control" id="medicinelink" placeholder="Enter medicine link" required>
        </div>

        <button type="submit" class="btn btn-success w-100">Add Medicine</button>
      </form>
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
