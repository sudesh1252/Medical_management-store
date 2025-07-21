package com.connectiom;

import java.sql.Connection;
import java.sql.DriverManager;

public class jdbc_connection {


    public static Connection con;

    public static Connection getCon()
    {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con= DriverManager.getConnection("jdbc:mysql://localhost:3306/medical_project","root","root");
            return con;
        }
        catch (Exception e)
        {
            e.printStackTrace();
        }
        return null;
    }
}
