package com.entity;
import java.sql.Date;
public class saleget {

    private String Customer_Name,Customer_Address,Medicine_Name;
    private int Invoice_No,Total_Amount,id;
    private Date Date;

    public String getCustomer_Name() {
        return Customer_Name;
    }

    public void setCustomer_Name(String customer_Name) {
        Customer_Name = customer_Name;
    }

    public String getCustomer_Address() {
        return Customer_Address;
    }

    public void setCustomer_Address(String customer_Address) {
        Customer_Address = customer_Address;
    }

    public String getMedicine_Name() {
        return Medicine_Name;
    }

    public void setMedicine_Name(String medicine_Name) {
        Medicine_Name = medicine_Name;
    }

    public int getInvoice_No() {
        return Invoice_No;
    }

    public void setInvoice_No(int invoice_No) {
        Invoice_No = invoice_No;
    }

    public int getTotal_Amount() {
        return Total_Amount;
    }

    public void setTotal_Amount(int total_Amount) {
        Total_Amount = total_Amount;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Date getDate() {
        return Date;
    }

    public void setDate(Date date) {
        Date = date;
    }

    public long getMobile_Number() {
        return Mobile_Number;
    }

    public void setMobile_Number(long mobile_Number) {
        Mobile_Number = mobile_Number;
    }

    private long Mobile_Number;


}
