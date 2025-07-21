package com.module;

import com.entity.buyget;
import com.entity.managestockget;
import com.entity.saleget;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class Promodule {

    private Connection con;

    public Promodule(Connection con)
    {
        super();
        this.con=con;
    }
//************************************ Online Sle ********************************8
//insert data in salget
    public boolean addsaleinfo2(saleget s) throws SQLException {
        boolean b = false;
        String sql = "INSERT INTO saleget (Customer_Name, Mobile_Number, Customer_Address,Invoice_No, Date,Medicine_Name,Total_Amount) VALUES (?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, s.getCustomer_Name());
        ps.setLong(2, s.getMobile_Number());
        ps.setString(3, s.getCustomer_Address());
        ps.setLong(4, s.getInvoice_No());
        ps.setDate(5, s.getDate());
        ps.setString(6, s.getMedicine_Name());
        ps.setInt(7, s.getTotal_Amount());


//        ps.setString(3, s.getEmail());
//        ps.setInt(4, s.getAge());
//        ps.setInt(7, s.getBatch_No());
//        ps.setInt(9, s.getQuantity());
//        ps.setString(11, s.getPayment_Method());

        int i = ps.executeUpdate();
        if (i == 1) {
            b = true;
            System.out.println("Record inserted successfully into 'saleget'");
        }
        return b;
    }



   // display all data from salget
    public List<saleget> displaysaleinfo() throws SQLException {
        List<saleget> list = new ArrayList<saleget>();
        String sql = "SELECT * FROM saleget";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            saleget m = new saleget();
            m.setId(rs.getInt("Id"));
            m.setCustomer_Name(rs.getString("Customer_Name"));
            m.setMobile_Number(rs.getLong("Mobile_Number"));
            m.setCustomer_Address(rs.getString("Customer_Address"));
            m.setInvoice_No(rs.getInt("Invoice_No"));
            m.setDate(rs.getDate("Date"));
            m.setMedicine_Name(rs.getString("Medicine_Name"));
            m.setTotal_Amount(rs.getInt("Total_Amount"));



//            m.setEmail(rs.getString("Email"));
//            m.setAge(rs.getInt("Age"));
//            m.setBatch_No(rs.getInt("Batch_No"));
//            m.setQuantity(rs.getInt("Quantity"));
//            m.setPayment_Method(rs.getString("Payment_Method"));

            list.add(m);
        }

        return list;
    }



    //delete data from salaget table /customer info
    public int delete1(int id) throws SQLException {

        int i=0;
        String sql="delete from saleget where id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1,id);
        i=ps.executeUpdate();
        if(i>0)
        {
            i=1;
            System.out.println("Delete Successfully");
        }
        return i;
    }


// *********************** Display Data in customerreportUpdate.jsp **********************8
    public List<saleget> checkcustomerid(int id) throws SQLException {
        List<saleget> list = new ArrayList<saleget>();
        saleget m=null;
        String sql = "SELECT * FROM saleget where id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1,id);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            m = new saleget();
            m.setId(rs.getInt(1));
            m.setCustomer_Name(rs.getString(2));
            m.setMobile_Number(rs.getLong(3));
            m.setCustomer_Address(rs.getString(4));
            m.setInvoice_No(rs.getInt(5));
            m.setDate(rs.getDate(6));
            m.setMedicine_Name(rs.getString(7));
            m.setTotal_Amount(rs.getInt(8));

//            m.setEmail(rs.getString(4));
//            m.setAge(rs.getInt(5));
//            m.setBatch_No(rs.getInt(8));
//            m.setQuantity(rs.getInt(10));
//            m.setPayment_Method(rs.getString(12));

            list.add(m);
        }

        return list;
    }


// ********************** Update Data From customerreport.jsp ********************************888
    public boolean Updatecustomerdetail(saleget s) throws SQLException {
        boolean b = false;
        String sql = "update saleget set Customer_Name=?, Mobile_Number=?, Customer_Address=?,  Date=?, Medicine_Name=?, Total_Amount=?, Payment_Method=? where id=?";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1,s.getCustomer_Name());
        ps.setLong(2, s.getMobile_Number());
        ps.setString(3, s.getCustomer_Address());
        ps.setInt(4, s.getInvoice_No());
        ps.setDate(5, s.getDate());
        ps.setString(6, s.getMedicine_Name());
        ps.setInt(7, s.getTotal_Amount());
        ps.setInt(8,s.getId());


//        ps.setString(3,s.getEmail());
//        ps.setInt(4,s.getAge());
//        ps.setInt(7, s.getBatch_No());
//        ps.setInt(9,s.getQuantity());
//        ps.setString(11,s.getPayment_Method());

        int i = ps.executeUpdate();
        if (i == 1) {
            b = true;
            System.out.println("Record inserted Successfully");
        }
        return b;
    }




// ****************************************** Onaline Buy ********************************8

    //insert data in buyget
    public boolean addbuyinfo2(buyget s) throws SQLException {
        boolean b = false;
        String sql = "INSERT INTO buyget (Supplier_Name, Mobile_Number, Email, Age, Supplier_Address, Medicine_Name, Batch_No, Date, Quantity, Total_Amount, Payment_Method) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, s.getSupplier_Name());
        ps.setLong(2, s.getMobile_Number());
        ps.setString(3, s.getEmail());
        ps.setInt(4, s.getAge());
        ps.setString(5, s.getSupplier_Address());
        ps.setString(6, s.getMedicine_Name());
        ps.setInt(7, s.getBatch_No());
        ps.setDate(8, s.getDate()); // java.sql.Date
        ps.setInt(9, s.getQuantity());
        ps.setInt(10, s.getTotal_Amount());
        ps.setString(11, s.getPayment_Method());

        int i = ps.executeUpdate();
        if (i == 1) {
            b = true;
            System.out.println("Record inserted successfully into 'buyget'");
        }
        return b;
    }



    // display all data from buyget
    public List<buyget> displaysbuyinfo() throws SQLException {
        List<buyget> list = new ArrayList<buyget>();
        buyget m=null;
        String sql = "SELECT * FROM buyget";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            m = new buyget();
            m.setId(rs.getInt("Id"));
            m.setSupplier_Name(rs.getString("Supplier_Name"));
            m.setMobile_Number(rs.getLong("Mobile_Number"));
            m.setEmail(rs.getString("Email"));
            m.setAge(rs.getInt("Age"));
            m.setSupplier_Address(rs.getString("Supplier_Address"));
            m.setMedicine_Name(rs.getString("Medicine_Name"));
            m.setBatch_No(rs.getInt("Batch_No"));
            m.setDate(rs.getDate("Date"));
            m.setQuantity(rs.getInt("Quantity"));
            m.setTotal_Amount(rs.getInt("Total_Amount"));
            m.setPayment_Method(rs.getString("Payment_Method"));

            list.add(m);
        }

        return list;
    }

    //delete data from buyget table /customer info
    public int deletebuy(int id) throws SQLException {

        int i=0;
        String sql="delete from buyget where id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1,id);
        i=ps.executeUpdate();
        if(i>0)
        {
            i=1;
            System.out.println("Delete Successfully");
        }
        return i;
    }





// *********************** Display Data in SupplierreportUpdate.jsp **********************8


    public List<buyget> checksupplierid(int id) throws SQLException {
        List<buyget> list = new ArrayList<buyget>();
        buyget m=null;
        String sql = "SELECT * FROM buyget where id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1,id);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            m = new buyget();
            m.setId(rs.getInt(1));
            m.setSupplier_Name(rs.getString(2));
            m.setMobile_Number(rs.getLong(3));
            m.setEmail(rs.getString(4));
            m.setAge(rs.getInt(5));
            m.setSupplier_Address(rs.getString(6));
            m.setMedicine_Name(rs.getString(7));
            m.setBatch_No(rs.getInt(8));
            m.setDate(rs.getDate(9));
            m.setQuantity(rs.getInt(10));
            m.setTotal_Amount(rs.getInt(11));
            m.setPayment_Method(rs.getString(12));

            list.add(m);
        }

        return list;
    }

// ********************** Update Data From SUPPLIERREPORT.jsp ********************************888


    public boolean Updatesupplierdetail(buyget s) throws SQLException {
        boolean b = false;
        String sql = "update buyget set Supplier_Name=?, Mobile_Number=?, Email=?, Age=?, Supplier_Address=?, Medicine_Name=?, Batch_No=?, Date=?, Quantity=?, Total_Amount=?, Payment_Method=? where id=?";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, s.getSupplier_Name());
        ps.setLong(2, s.getMobile_Number());
        ps.setString(3, s.getEmail());
        ps.setInt(4, s.getAge());
        ps.setString(5, s.getSupplier_Address());
        ps.setString(6, s.getMedicine_Name());
        ps.setInt(7, s.getBatch_No());
        ps.setDate(8, s.getDate()); // java.sql.Date
        ps.setInt(9, s.getQuantity());
        ps.setInt(10, s.getTotal_Amount());
        ps.setString(11, s.getPayment_Method());
        ps.setInt(12,s.getId());

        int i = ps.executeUpdate();
        if (i == 1) {
            b = true;
            System.out.println("Record inserted successfully into 'buyget'");
        }
        return b;
    }





// ******************************************* medicine /manege Stock ****************************8

    //insert data into managestockget
    public boolean insertmanageStock(managestockget s) throws SQLException {
        boolean b = false;
        String sql = "INSERT INTO managestockget (Medicine_Name, Batch_No, Expiry_Date, Quantity, Company_Name, Mobile_Number, Amount) VALUES (?, ?, ?, ?, ?, ?, ?)";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, s.getMedicine_Name());
        ps.setInt(2, s.getBatch_No());
        ps.setDate(3, s.getExpiry_Date());
        ps.setInt(4, s.getQuantity());
        ps.setString(5, s.getCompany_Name());
        ps.setLong(6, s.getMobile_Number());
        ps.setInt(7, s.getAmount());

        int i = ps.executeUpdate();
        if (i == 1) {
            b = true;
            System.out.println("Record inserted Successfully");
        }
        return b;
    }





//display data in
    public List<managestockget> displaysmanagestockinfo() throws SQLException {
        List<managestockget> list = new ArrayList<managestockget>();
        String sql = "SELECT * FROM managestockget";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            managestockget m = new managestockget();
            m.setId(rs.getInt("Id"));
            m.setMedicine_Name(rs.getString("Medicine_Name"));
            m.setBatch_No(rs.getInt("Batch_No"));
            m.setExpiry_Date(rs.getDate("Expiry_Date"));
            m.setQuantity(rs.getInt("Quantity"));
            m.setCompany_Name(rs.getString("Company_Name"));
            m.setMobile_Number(rs.getLong("Mobile_Number")); // should be long
            m.setAmount(rs.getInt("Amount"));

            list.add(m);
        }

        return list;
    }






    //delete data from managestockget table /manage info
    public int delete3(int id) throws SQLException {

        int i=0;
        String sql="delete from managestockget where id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1,id);
        i=ps.executeUpdate();
        if(i>0)
        {
            i=1;
            System.out.println("Delete Successfully");
        }
        return i;
    }




// *********************** Display Data in managestock.jsp/dashbord.jsp/medicinereport.jsp **********************8

    public List<managestockget> checkmanagestockid(int id) throws SQLException {
        List<managestockget> list = new ArrayList<managestockget>();
        managestockget m=null;
        String sql = "SELECT * FROM managestockget where id=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1,id);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            m = new managestockget();
            m.setId(rs.getInt(1));
            m.setMedicine_Name(rs.getString(2));
            m.setBatch_No(rs.getInt(3));
            m.setExpiry_Date(rs.getDate(4));
            m.setQuantity(rs.getInt(5));
            m.setCompany_Name(rs.getString(6));
            m.setMobile_Number(rs.getLong(7)); // should be long
            m.setAmount(rs.getInt(8));


            list.add(m);
        }

        return list;
    }

// ********************** Update Data From managestock.jsp/medicinereport.jsp ********************************888


    public boolean Updatemanagestock(managestockget s) throws SQLException {
        boolean b = false;
            String sql="update managestockget set Medicine_Name=?,Batch_No=?,Expiry_Date=?,Quantity=?,Company_Name=?,Mobile_Number=?,Amount=? where id=?";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, s.getMedicine_Name());
        ps.setInt(2, s.getBatch_No());
        ps.setDate(3, s.getExpiry_Date());
        ps.setInt(4, s.getQuantity());
        ps.setString(5, s.getCompany_Name());
        ps.setLong(6, s.getMobile_Number());
        ps.setInt(7, s.getAmount());
        ps.setInt(8,s.getId());

        int i = ps.executeUpdate();
        if (i == 1) {
            b = true;
            System.out.println("Record inserted Successfully");
        }
        return b;
    }




    // ************************************ Bill ***********************************

    public List<managestockget> checkmedicine() throws SQLException {
        List<managestockget> list = new ArrayList<managestockget>();
        String sql = "SELECT * FROM managestockget";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            managestockget m = new managestockget();

            m.setMedicine_Name(rs.getString("Medicine_Name"));

            list.add(m);
        }

        return list;
    }


    //display data in
    public List<managestockget> getPrice(String Medicine_Name) throws SQLException {
        List<managestockget> list = new ArrayList<managestockget>();
        managestockget m = null;

        String sql = "SELECT * FROM managestockget WHERE Medicine_Name = ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, Medicine_Name);  // use setString since it's a name
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            m = new managestockget();
            m.setAmount(rs.getInt("amount"));  // use column name if possible
            list.add(m);
        }

        return list;
    }



// ******************************** Dshbord ********************************88

    //In Stock
    public int Ins_tockCount() throws SQLException {
        String sql = "SELECT COUNT(Id) AS total FROM managestockget";
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getInt("total"); // get the count
        }
        return 0;
    }




    //Total Purchase
    public int Total_Purchased() throws SQLException {
        String sql = "SELECT SUM(Total_Amount) AS sumtotal FROM buyget"; // Replace 'purchase' with actual table name
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getInt("sumtotal");
        }
        return 0;
    }




    //Total Sold
    public int Total_Sold() throws SQLException {
        String sql = "SELECT SUM(Total_Amount) AS sumtotal FROM saleget"; // Replace 'purchase' with actual table name
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            return rs.getInt("sumtotal");
        }
        return 0;
    }

}
