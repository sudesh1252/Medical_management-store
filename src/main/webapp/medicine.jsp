<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Medicine Dashboard</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet"/>

  <style>
    body {
      margin: 0;
      padding: 0;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      overflow-x: hidden;
      background-color: #f8f9fa;
    }

    .navbar {
      position: fixed;
      top: 0;
      width: 100%;
      z-index: 1050;
      background-color: #25c0f0 !important;
    }

    #toggleSidebar {
      display: none;
      font-size: 1.8rem;
      background: none;
      border: none;
      color: white;
    }

    .navbar-brand img {
      width: 50px;
      height: 50px;
    }

    .sidebar {
      width: 250px;
      position: fixed;
      top: 56px;
      left: 0;
      height: 100vh;
      background-color: #25c0f0;
      color: white;
      padding-top: 20px;
      transition: all 0.3s ease;
      z-index: 1040;
    }

    .sidebar .nav-link {
      color: black;
      padding: 15px 20px;
      font-weight: 500;
    }

    .sidebar .nav-link:hover,
    .sidebar .nav-link.active {
      background-color: rgba(0, 0, 0, 0.1);
      color: white;
    }

    .main-content {
      margin-left: 250px;
      padding: 80px 20px 20px;
      min-height: 100vh;
    }

    .card {
      transition: transform 0.2s ease;
    }

    .card:hover {
      transform: scale(1.03);
    }

    /* Consistent image styling for all cards */
    .card-img-top {
      height: 200px;
      object-fit: cover;
      width: 100%;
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
    <button class="btn d-md-none" id="toggleSidebar"><i class="bi bi-list"></i></button>
    <a class="navbar-brand" href="#">
      <img src="images/logo1.jpg" class="rounded" alt="Logo">
    </a>
    <span class="navbar-text mx-auto d-none d-md-block fs-4 fw-bold text-dark">MEDICINES</span>
  </div>
</nav>

<!-- Sidebar -->
<%@include file="sidebar.jsp"%>

<!-- Overlay (for mobile) -->
<div id="overlay"></div>

<!-- Main Content -->
<div class="main-content">
  <div class="container-fluid">
    <!-- Action Buttons -->
    <div class="d-flex justify-content-end mb-3 gap-2">
      <a href="medicineadd.jsp">
        <button class="btn btn-dark"><i class="bi bi-plus-circle me-1"></i>Add</button>
      </a>
      <button class="btn btn-danger"><i class="bi bi-trash me-1"></i>Delete</button>
    </div>

    <!-- Medicine Cards Row 1 -->
    <div class="row g-4">
      <div class="col-sm-6 col-md-4 col-lg-4">
        <div class="card h-100 shadow-sm">
          <img src="images/Analgesics2.jpg" class="card-img-top" alt="Analgesics">
          <div class="card-body">
            <h5 class="card-title">Analgesics</h5>
            <a href="https://www.google.com/search?q=Analgesics" target="_blank" class="btn btn-primary w-100">See more</a>
          </div>
        </div>
      </div>

      <div class="col-sm-6 col-md-4 col-lg-4">
        <div class="card h-100 shadow-sm">
          <img src="images/antibiotics.jpg" class="card-img-top" alt="Antibiotics">
          <div class="card-body">
            <h5 class="card-title">Antibiotics</h5>
            <a href="https://www.google.com/search?q=Antibiotics" target="_blank" class="btn btn-primary w-100">See more</a>
          </div>
        </div>
      </div>

      <div class="col-sm-6 col-md-4 col-lg-4">
        <div class="card h-100 shadow-sm">
          <img src="images/Antivirals.jpg" class="card-img-top" alt="Antivirals">
          <div class="card-body">
            <h5 class="card-title">Antivirals</h5>
            <a href="https://www.google.com/search?q=Antivirals" target="_blank" class="btn btn-primary w-100">See more</a>
          </div>
        </div>
      </div>
    </div>

    <!-- Medicine Cards Row 2 -->
    <div class="row g-4 mt-2">
      <div class="col-sm-6 col-md-4 col-lg-4">
        <div class="card h-100 shadow-sm">
          <img src="images/Anti_inflammatory _Drugs.jpg" class="card-img-top" alt="Anti-inflammatory">
          <div class="card-body">
            <h5 class="card-title">Anti-inflammatory Drugs</h5>
            <a href="https://www.google.com/search?q=Anti-inflammatory+Drugs" target="_blank" class="btn btn-primary w-100">See more</a>
          </div>
        </div>
      </div>

      <div class="col-sm-6 col-md-4 col-lg-4">
        <div class="card h-100 shadow-sm">
          <img src="images/Cardiovascular_Drugs.jpg" class="card-img-top" alt="Cardiovascular Drugs">
          <div class="card-body">
            <h5 class="card-title">Cardiovascular Drugs</h5>
            <a href="https://www.google.com/search?q=Cardiovascular+Drugs" target="_blank" class="btn btn-primary w-100">See more</a>
          </div>
        </div>
      </div>

      <div class="col-sm-6 col-md-4 col-lg-4">
        <div class="card h-100 shadow-sm">
          <img src="images/Endocrine_Medications.jpg" class="card-img-top" alt="Endocrine Medications">
          <div class="card-body">
            <h5 class="card-title">Endocrine Medications</h5>
            <a href="https://www.google.com/search?q=Endocrine+Medications" target="_blank" class="btn btn-primary w-100">See more</a>
          </div>
        </div>
      </div>
    </div>

    <!-- Medicine Cards Row 3 -->
    <div class="row g-4 mt-2">
      <div class="col-sm-6 col-md-4 col-lg-4">
        <div class="card h-100 shadow-sm">
          <img src="images/Antifungals.jpg" class="card-img-top" alt="Antifungals">
          <div class="card-body">
            <h5 class="card-title">Antifungals</h5>
            <a href="https://www.google.com/search?q=Antifungals" target="_blank" class="btn btn-primary w-100">See more</a>
          </div>
        </div>
      </div>

      <div class="col-sm-6 col-md-4 col-lg-4">
        <div class="card h-100 shadow-sm">
          <img src="images/Antidepressants.jpg" class="card-img-top" alt="Antidepressants">
          <div class="card-body">
            <h5 class="card-title">Antidepressants</h5>
            <a href="https://www.google.com/search?q=Antidepressants" target="_blank" class="btn btn-primary w-100">See more</a>
          </div>
        </div>
      </div>
    </div>
  </div>
</div>

<!-- Script -->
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
