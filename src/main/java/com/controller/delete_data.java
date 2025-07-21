package com.controller;

import com.connectiom.jdbc_connection;
import com.module.Promodule;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/delete_data")
public class delete_data extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        System.out.println("Deleting ID: " + id);

        try {
            Promodule p = new Promodule(jdbc_connection.getCon());
            int result = p.delete1(id);
            if (result == 1) {
                resp.sendRedirect("customerreport.jsp");
            } else {
                resp.getWriter().write("Deletion failed.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("Error: " + e.getMessage());
        }


        try {
            Promodule p = new Promodule(jdbc_connection.getCon());
            int result = p.deletebuy(id);
            if (result == 1) {
                resp.sendRedirect("customerreport.jsp");
            } else {
                resp.getWriter().write("Deletion failed.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("Error: " + e.getMessage());
        }


        try {
            Promodule p = new Promodule(jdbc_connection.getCon());
            int result = p.delete3(id);
            if (result == 1) {
                resp.sendRedirect("managestock.jsp");
            } else {
                resp.getWriter().write("Deletion failed.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().write("Error: " + e.getMessage());
        }


            }


        @Override
        protected void doPost (HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
            doGet(req, resp);
        }
    }

