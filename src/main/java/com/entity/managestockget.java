package com.entity;

import java.sql.Date;

public class managestockget {


    private String Company_Name,Medicine_Name;
    private int Amount,Batch_No,Quantity,id;

    public String getCompany_Name() {
        return Company_Name;
    }

    public void setCompany_Name(String company_Name) {
        Company_Name = company_Name;
    }

    public String getMedicine_Name() {
        return Medicine_Name;
    }

    public void setMedicine_Name(String medicine_Name) {
        Medicine_Name = medicine_Name;
    }

    public int getAmount() {
        return Amount;
    }

    public void setAmount(int amount) {
        Amount = amount;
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

    private long Mobile_Number;  // ✅ was: int
    public long getMobile_Number() { return Mobile_Number; }
    public void setMobile_Number(long mobile_Number) { Mobile_Number = mobile_Number; }


    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Date getExpiry_Date() {
        return Expiry_Date;
    }

    public void setExpiry_Date(Date expiry_Date) {
        Expiry_Date = expiry_Date;
    }

    private java.sql.Date Expiry_Date;
}
