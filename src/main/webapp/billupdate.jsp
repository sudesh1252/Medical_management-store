<%@ page import="com.module.Promodule" %>
<%@ page import="com.connectiom.jdbc_connection" %>
<%@ page import="java.util.List" %>
<%@ page import="com.entity.managestockget" %>
<%@ page import="com.entity.saleget" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <title>Medical Store Invoice</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <style>
        body {
            background: #f8f9fa;
            font-family: 'Segoe UI', sans-serif;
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
        }

        .invoice-box {
            background: #ffffff;
            padding: 30px;
            border-radius: 10px;
            border: 1px solid #000;
        }

        h1,
        h5 {
            color: #3252e4;
        }

        .table {
            border: 1px solid #000;
            border-collapse: collapse;
            border-radius: 5px;
        }

        .table th {
            background-color: #f1f1f1;
            color: #000;
            border: 1px solid #000;
            font-weight: 600;
            text-transform: uppercase;
            font-size: 0.95rem;
        }

        .table td {
            background-color: #ffffff;
            border: 1px solid #000;
            font-size: 0.95rem;
            vertical-align: middle;
        }

        .table tbody tr:hover {
            background-color: #f9f9f9;
            transition: background-color 0.3s ease;
        }

        .form-control {
            border: 1px solid #000;
            border-radius: 0.375rem;
        }

        .section-border {
            border: 1px solid #000;
            border-radius: 5px;
            padding: 15px;
            margin-bottom: 20px;
        }

        .btn-custom {
            background-color: #333;
            color: #fff;
        }

        .btn-custom:hover {
            background-color: #000;
        }

        @media print {
            .no-print {
                display: none !important;
            }

            body {
                background: white;
            }

            .invoice-box {
                box-shadow: none;
                border: none;
            }

            .table th,
            .table td {
                -webkit-print-color-adjust: exact;
                print-color-adjust: exact;
            }

            .table th {
                background-color: #f1f1f1 !important;
                color: #000 !important;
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

            @media print {
                body * {
                    visibility: hidden;
                }
                #invoice-section, #invoice-section * {
                    visibility: visible;
                }
                #invoice-section {
                    position: absolute;
                    left: 0;
                    top: 0;
                    width: 100%;
                }
            }

        }
    </style>
</head>

<body>
<!-- Navbar -->
<nav class="navbar navbar-expand-md shadow">
    <div class="container-fluid">
        <button id="toggleSidebar" class="btn d-md-none">
            <i class="bi bi-list"></i>
        </button>
        <a class="navbar-brand" href="#"><img src="images/logo1.jpg" class="rounded" alt="Logo" /></a>
        <span class="navbar-text mx-auto d-none d-md-block fs-4 fw-bold text-dark">BILL</span>
    </div>
</nav>

<!-- Sidebar -->
<%@include file="sidebar.jsp"%>



<!-- Overlay for small screens -->
<div id="overlay"></div>

<div class="main-content">
    <div class="container my-5">
        <div class="invoice-box" id="invoice-section">
            <div class="text-center mb-4">
                <h1><strong>SHREE MEDICAL STORE</strong></h1>
                <p class="text-muted">Your trusted healthcare partner</p>
            </div>
            <%
                try {


                    int id=Integer.parseInt(request.getParameter("id"));
                    Promodule p4=new Promodule(jdbc_connection.getCon());
                    List<saleget> al4=p4.checkcustomerid(id);
                    for (saleget r:al4){
            %>
            <form action="getsaleinfo" method="post">

                <!-- Customer Info -->
                <div class="section-border no-print">
                    <div class="row">
                        <div class="col-md-4">
                            <label class="form-label"><strong>Customer Name:</strong></label>
                            <input type="text" class="form-control" id="customerName"
                                   placeholder="Enter customer name" name="Customer_Name" value="<%=r.getCustomer_Name()%>"/>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label"><strong>Mobile Number:</strong></label>
                            <input type="tel" class="form-control" id="mobileNumber"
                                   placeholder="Enter mobile number" name="Mobile_Number" value="<%=r.getMobile_Number()%>"/>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label"><strong>Address:</strong></label>
                            <input type="text" class="form-control" id="address" placeholder="Enter address" name="Customer_Address" value="<%=r.getCustomer_Address()%>" />
                        </div>
                    </div>
                </div>

                <!-- Display Customer Info -->
                <div class="border p-3 mb-4 rounded" section-border>
                    <div class="row">
                        <!-- Invoice Number -->
                        <div class="col-md-6 mb-2">
                            <label for="invoiceNumber" class="form-label"><strong>Invoice No:</strong></label>
                            <input type="text" class="form-control" id="invoiceNumber"
                                   placeholder="Enter Invoice Number" name="Invoice_No" value="<%=r.getInvoice_No()%>"/>
                        </div>

                        <!-- Invoice Date -->
                        <div class="col-md-6 mb-2">
                            <label for="invoiceDate" class="form-label"><strong>Date:</strong></label>
                            <input type="date" class="form-control" id="invoiceDate" name="Date" value="<%=r.getDate()%>"/>
                        </div>
                    </div>
                </div>


                <!-- Add Medicine Form -->
                <div class="section-border no-print">
                    <h5 class="mb-3">Add Medicine</h5>
                    <div class="row g-3 align-items-end">

                        <!-- Static Dropdown Button -->
                        <div class="col-md-3">
                            <div class="dropdown w-100">
                                <label for="medicineName">Choose a Medicine:</label>
                                <%--              <select name="medicine" id="medicineName" class="form-control">--%>
                                <%--                <%--%>
                                <%--                  Promodule p=new Promodule(jdbc_connection.getCon());--%>
                                <%--                  List<managestockget> al=p.checkmedicine();--%>
                                <%--                  for(managestockget m:al){--%>
                                <%--                %>--%>
                                <%--                <option value="<%=m.getMedicine_Name()%>"><%=m.getMedicine_Name()%></option>--%>
                                <%--                <%}%>--%>
                                <%--              </select>--%>

                                <form method="get" action="bill.jsp">
                                    <select name="Medicine_Name" onchange="this.form.submit()" id="Medicine_Name" class="form-control" value="<%=r.getMedicine_Name()%>">
                                        <%--                  <option>Choose Medicine:</option>--%>

                                        <%
                                            Promodule p = new Promodule(jdbc_connection.getCon());
                                            List<managestockget> al = p.checkmedicine();
                                            for (managestockget m : al) {
                                        %>
                                        <option value="<%= m.getMedicine_Name() %>"><%= m.getMedicine_Name() %></option>
                                        <%
                                            }
                                        %>
                                    </select>
                                </form>


                            </div>
                        </div>

                        <!-- Quantity -->
                        <div class="col-md-2">
                            <input type="number" class="form-control" placeholder="Qty" min="1" id="quantity"/>
                        </div>

                        <!-- Price -->
                        <div class="col-md-2">
                            <%--            <input type="number" class="form-control" placeholder="Price" min="0" step="0.01" id="price" value="<%=p2.getAmount()%>"/>--%>

                            <%
                                try {
                                    String Medicine_Name = request.getParameter("Medicine_Name");
                                    if (Medicine_Name != null && !Medicine_Name.isEmpty()) {
                                        Promodule p3 = new Promodule(jdbc_connection.getCon());
                                        List<managestockget> al2 = p3.getPrice(Medicine_Name);
                                        for (managestockget p2 : al2) {
                            %>
                            <input type="number" class="form-control" placeholder="Price" min="0" step="0.01" id="price" value="<%= p2.getAmount() %>"/>
                            <%
                                        }
                                    }
                                } catch (Exception e) {
                                    e.printStackTrace();
                                }
                            %>

                        </div>

                        <!-- Add Button -->
                        <div class="col-md-2">
                            <button class="btn btn-primary w-100" onclick="addItem()" >Add</button>
                        </div>

                    </div>
                </div>



                <!-- Invoice Table -->
                <table class="table table-bordered table-striped mt-3">
                    <thead>
                    <tr>
                        <!-- <th>Sr.No</th> -->
                        <%--          <th>sr</th>--%>
                        <th>Medicine</th>
                        <th>Quantity</th>
                        <th>Price</th>
                        <th>Total</th>
                        <th class="no-print">Action</th>
                    </tr>
                    </thead>
                    <tbody id="invoiceItems"></tbody>
                    <tfoot>
                    <tr>
                        <th colspan="4" class="text-end" >Grand Total</th>
                        <th colspan="2" id="grandTotal" name="Total_Amount" value="<%=r.getTotal_Amount()%>">0.00</th>
                    </tr>
                    </tfoot>
                </table>

                <div class="text-center mt-4">
                    <p class="text-muted">
                        Thank you for choosing <strong>SHREE MEDICAL STORE</strong>
                    </p>
                </div>

                <div class="text-center no-print mt-3">
                    <button class="btn btn-success px-4" type="submit">
                        submit
                    </button>
                    <button class="btn btn-danger px-4" onclick="prepareInvoice()">
                        Print Invoice
                    </button>
                </div>
            </form>

            <%
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>
        </div>
    </div>
</div>


<script>
    let total = 0;

    function addItem() {
        const name = document.getElementById('Medicine_Name').value;
        // trim();
        const qty = parseInt(document.getElementById('quantity').value);
        const price = parseFloat(document.getElementById('price').value);

        if (!name || isNaN(qty) || isNaN(price)) {
            alert('Please enter valid medicine details.');
            return;
        }

        const table = document.getElementById('invoiceItems');
        let found = false;

        for (let i = 0; i < table.rows.length; i++) {
            const row = table.rows[i];
            const medName = row.cells[0].textContent;

            if (medName === name) {
                const currentQty = parseInt(row.cells[1].textContent);
                const newQty = currentQty + qty;
                const newTotal = newQty * price;

                row.cells[1].textContent = newQty;
                row.cells[2].textContent = price.toFixed(2);
                row.cells[3].textContent = newTotal.toFixed(2);

                total += qty * price;
                found = true;
                break;
            }
        }

        if (!found) {
            const itemTotal = qty * price;
            total += itemTotal;

            const row = table.insertRow();
            row.innerHTML = `
        <td>${name}</td>
        <td>${qty}</td>
        <td>${price.toFixed(2)}</td>
        <td>${itemTotal.toFixed(2)}</td>
        <td class="no-print text-center">
          <button class="btn btn-sm btn-danger" onclick="deleteRow(this)">Delete</button>
        </td>
      `;
        }

        document.getElementById('grandTotal').textContent = total.toFixed(2) ;

        // Reset fields
        document.getElementById('Medicine_Name').value = '';
        document.getElementById('quantity').value = '';
        document.getElementById('price').value = '';
    }

    function deleteRow(btn) {
        const row = btn.closest('tr');
        const rowTotal = parseFloat(row.cells[3].textContent);
        row.remove();
        total -= rowTotal;
        document.getElementById('grandTotal').textContent = total.toFixed(2);
    }

    function prepareInvoice() {
        // Copy customer info into visible section if needed
        const name = document.getElementById('customerName').value;
        const mobile = document.getElementById('mobileNumber').value;
        const address = document.getElementById('address').value;

        // Optionally insert a display block for print:
        const infoBox = document.createElement("div");
        infoBox.classList.add("mb-4");
        infoBox.innerHTML = `
      <h5>Customer Info</h5>
      <p><strong>Name:</strong> ${name}</p>
      <p><strong>Mobile:</strong> ${mobile}</p>
      <p><strong>Address:</strong> ${address}</p>
      <hr>
    `;

        // Insert before the invoice table
        const invoiceSection = document.getElementById("invoice-section");
        invoiceSection.insertBefore(infoBox, invoiceSection.querySelector("table"));

        // Trigger print (only invoice-section will be printed via CSS)
        window.print();

        // Remove added infoBox after printing
        invoiceSection.removeChild(infoBox);
    }


    // Toggle Button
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