package com.entity;

import java.sql.Date;

public class buyget {

    private String Supplier_Name,Supplier_Address,Email,Medicine_Name,Payment_Method;
    private int Age,Batch_No,Quantity,Total_Amount,id;
    private java.sql.Date Date;

    public String getSupplier_Name() {
        return Supplier_Name;
    }

    public void setSupplier_Name(String supplier_Name) {
        Supplier_Name = supplier_Name;
    }

    public String getSupplier_Address() {
        return Supplier_Address;
    }

    public void setSupplier_Address(String supplier_Address) {
        Supplier_Address = supplier_Address;
    }

    public String getEmail() {
        return Email;
    }

    public void setEmail(String email) {
        Email = email;
    }

    public String getMedicine_Name() {
        return Medicine_Name;
    }

    public void setMedicine_Name(String medicine_Name) {
        Medicine_Name = medicine_Name;
    }

    public String getPayment_Method() {
        return Payment_Method;
    }

    public void setPayment_Method(String payment_Method) {
        Payment_Method = payment_Method;
    }

    public int getAge() {
        return Age;
    }

    public void setAge(int age) {
        Age = age;
    }

    public int getBatch_No() {
        return Batch_No;
    }

    public void setBatch_No(int batch_No) {
        Batch_No = batch_No;
    }

    public int getQuantity() {
        return Quantity;
    }

    public void setQuantity(int quantity) {
        Quantity = quantity;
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

    public java.sql.Date getDate() {
        return Date;
    }

    public void setDate(java.sql.Date date) {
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
