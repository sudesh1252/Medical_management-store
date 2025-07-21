package com.controller;

import com.connectiom.jdbc_connection;
import com.entity.managestockget;
import com.entity.saleget;
import com.module.Promodule;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;

@WebServlet("/Updatemanagestock")
public class Updatemanagestock extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        resp.getWriter().append("Served At").append(req.getContextPath());
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int Id=Integer.parseInt(req.getParameter("Id"));
        String Medicine_Name = req.getParameter("Medicine_Name");
        int Batch_No = Integer.parseInt(req.getParameter("Batch_No"));
        Date sqlDate = Date.valueOf(req.getParameter("Expiry_Date"));
        int Quantity = Integer.parseInt(req.getParameter("Quantity"));
        String Company_Name = req.getParameter("Company_Name");
        long Mobile_Number = Long.parseLong(req.getParameter("Mobile_Number"));
        int Amount = Integer.parseInt(req.getParameter("Amount"));

        // Populate bean
        managestockget msg = new managestockget();
        msg.setId(Id);
        msg.setMedicine_Name(Medicine_Name);
        msg.setBatch_No(Batch_No);
        msg.setExpiry_Date(sqlDate);
        msg.setQuantity(Quantity);
        msg.setCompany_Name(Company_Name);
        msg.setMobile_Number(Mobile_Number);  //  No cast
        msg.setAmount(Amount);

        // Insert to DB

            Promodule p = new Promodule(jdbc_connection.getCon());
            boolean b = p.Updatemanagestock(msg);
            if (b) {
                resp.sendRedirect("managestockform.jsp");  // Redirect to form or list
            } else {
                resp.getWriter().write("Record insert failed.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("Exception: " + e.getMessage());
        }




    }
}
