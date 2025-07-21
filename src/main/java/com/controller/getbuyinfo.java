package com.controller;

import com.connectiom.jdbc_connection;
import com.entity.buyget;
import com.module.Promodule;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/getbuyinfo")
public class getbuyinfo extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.getWriter().append("Served at :").append(req.getContextPath());
    }


    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String Supplier_Name = req.getParameter("Supplier_Name");
        long Mobile_Number = Long.parseLong(req.getParameter("Mobile_Number"));
        String Email = req.getParameter("Email");
        int Age = Integer.parseInt(req.getParameter("Age"));
        String Supplier_Address = req.getParameter("Supplier_Address");
        String Medicine_Name = req.getParameter("Medicine_Name");
        int Batch_No = Integer.parseInt(req.getParameter("Batch_No"));
        Date sqlDate = Date.valueOf(req.getParameter("Date"));  // yyyy-MM-dd
        int Quantity = Integer.parseInt(req.getParameter("Quantity"));
        int Total_Amount = Integer.parseInt(req.getParameter("Total_Amount"));
        String Payment_Method = req.getParameter("Payment_Method");

        // Set data in bean
        buyget buyget=new buyget();
        buyget.setSupplier_Name(Supplier_Name);
        buyget.setMobile_Number(Mobile_Number);
        buyget.setEmail(Email);
        buyget.setAge(Age);
        buyget.setSupplier_Address(Supplier_Address);
        buyget.setMedicine_Name(Medicine_Name);
        buyget.setBatch_No(Batch_No);
        buyget.setDate(sqlDate);
        buyget.setQuantity(Quantity);
        buyget.setTotal_Amount(Total_Amount);
        buyget.setPayment_Method(Payment_Method);


        // Database insertion
        try {
            Promodule p = new Promodule(jdbc_connection.getCon());
            boolean b = p.addbuyinfo2(buyget);
            if (b) {
                resp.sendRedirect(req.getContextPath() + "/onlinebuy.jsp");
            } else {
                resp.getWriter().write("Record insert failed.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("Exception: " + e.getMessage());
        }
    }

}

