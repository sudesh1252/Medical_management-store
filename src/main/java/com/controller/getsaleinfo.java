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
import java.util.List;

@WebServlet("/getsaleinfo")
public class getsaleinfo extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.getWriter().append("Served at :").append(req.getContextPath());
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Get form parameters
        String Customer_Name = req.getParameter("Customer_Name");
        long Mobile_Number = Long.parseLong(req.getParameter("Mobile_Number"));
        String Customer_Address = req.getParameter("Customer_Address");
        int Invoice_No=Integer.parseInt((req.getParameter("Invoice_No")));
        Date sqlDate = Date.valueOf(req.getParameter("Date"));  // Must be yyyy-MM-dd
        String Medicine_Name = req.getParameter("Medicine_Name");
        int Total_Amount = Integer.parseInt(req.getParameter("Total_Amount"));


//        String Email = req.getParameter("Email");
//        int Age = Integer.parseInt(req.getParameter("Age"));
//        int Batch_No = Integer.parseInt(req.getParameter("Batch_No"));
//        int Quantity = Integer.parseInt(req.getParameter("Quantity"));
//        String Payment_Method = req.getParameter("Payment_Method");

        // Debug print
        System.out.println("Customer Name: " + Customer_Name);
        System.out.println("Mobile Number: " + Mobile_Number);
        System.out.println("Customer Address: " + Customer_Address);
        System.out.println("Invoice No: " + Invoice_No);
        System.out.println("Date: " + sqlDate);
        System.out.println("Medicine Name: " + Medicine_Name);
        System.out.println("Total Amount: " + Total_Amount);


//        System.out.println("Email: " + Email);
//        System.out.println("Age: " + Age);
//        System.out.println("Batch No: " + Batch_No);
//        System.out.println("Quantity: " + Quantity);
//        System.out.println("Payment Method: " + Payment_Method);

        // Set data in bean
        saleget sg = new saleget();
        sg.setCustomer_Name(Customer_Name);
        sg.setMobile_Number(Mobile_Number);
        sg.setCustomer_Address(Customer_Address);
        sg.setInvoice_No(Invoice_No);
        sg.setDate(sqlDate);
        sg.setMedicine_Name(Medicine_Name);
        sg.setTotal_Amount(Total_Amount);


//        sg.setEmail(Email);
//        sg.setAge(Age);
//        sg.setBatch_No(Batch_No);
//        sg.setQuantity(Quantity);
//        sg.setPayment_Method(Payment_Method);

        // Database insertion
        try {
            Promodule p = new Promodule(jdbc_connection.getCon());
            boolean b = p.addsaleinfo2(sg);
            if (b) {
                resp.sendRedirect(req.getContextPath() + "/bill.jsp");
            } else {
                resp.getWriter().write("Record insert failed.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("Exception: " + e.getMessage());
        }




    }
}
