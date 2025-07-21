package com.controller;

import com.connectiom.jdbc_connection;
import com.entity.saleget;
import com.module.Promodule;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/Updatecustomerrepoet")
public class Updatecustomerrepoet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.getWriter().append("Served At:").append(req.getContextPath());
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
//        doGet(req, resp);

        try {

            // Get form parameters
            int Id=Integer.parseInt(req.getParameter("Id"));
            String Customer_Name = req.getParameter("Customer_Name");
            long Mobile_Number = Long.parseLong(req.getParameter("Mobile_Number"));
            String Email = req.getParameter("Email");
            int Age = Integer.parseInt(req.getParameter("Age"));
            String Customer_Address = req.getParameter("Customer_Address");
            String Medicine_Name = req.getParameter("Medicine_Name");
            int Batch_No = Integer.parseInt(req.getParameter("Batch_No"));
            Date sqlDate = Date.valueOf(req.getParameter("Date"));  // Must be yyyy-MM-dd
            int Quantity = Integer.parseInt(req.getParameter("Quantity"));
            int Total_Amount = Integer.parseInt(req.getParameter("Total_Amount"));
            String Payment_Method = req.getParameter("Payment_Method");

            // Debug print
            System.out.println("Id"+Id);
            System.out.println("Customer Name: " + Customer_Name);
            System.out.println("Mobile Number: " + Mobile_Number);
            System.out.println("Email: " + Email);
            System.out.println("Age: " + Age);
            System.out.println("Customer Address: " + Customer_Address);
            System.out.println("Medicine Name: " + Medicine_Name);
            System.out.println("Batch No: " + Batch_No);
            System.out.println("Date: " + sqlDate);
            System.out.println("Quantity: " + Quantity);
            System.out.println("Total Amount: " + Total_Amount);
            System.out.println("Payment Method: " + Payment_Method);

            // Set data in bean
            saleget sg = new saleget();
            sg.setId(Id);
            sg.setCustomer_Name(Customer_Name);
            sg.setMobile_Number(Mobile_Number);
            sg.setCustomer_Address(Customer_Address);
            sg.setInvoice_No(Batch_No);
            sg.setDate(sqlDate);
            sg.setMedicine_Name(Medicine_Name);
            sg.setTotal_Amount(Total_Amount);
//
//            sg.setEmail(Email);
//            sg.setAge(Age);
//            sg.setBatch_No(Batch_No);
//            sg.setQuantity(Quantity);
//            sg.setPayment_Method(Payment_Method);

            // Insert to DB

            Promodule p = new Promodule(jdbc_connection.getCon());
            boolean b = p.Updatecustomerdetail(sg);
            if (b) {
                resp.sendRedirect("customerreport.jsp");  // Redirect to form or list
            } else {
                resp.getWriter().write("Record insert failed.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("Exception: " + e.getMessage());
        }
    }
}
