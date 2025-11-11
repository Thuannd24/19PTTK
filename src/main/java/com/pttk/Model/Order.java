package com.pttk.Model;

import java.sql.Date;

public class Order {
    private int id;
    private float totalAmount;
    private Date orderDate;
    private String status;
    private String orderChannel;
    private String note;
    private int tblCustomerid;

    public Order() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public float getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(float totalAmount) {
        this.totalAmount = totalAmount;
    }

    public Date getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Date orderDate) {
        this.orderDate = orderDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getOrderChannel() {
        return orderChannel;
    }

    public void setOrderChannel(String orderChannel) {
        this.orderChannel = orderChannel;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public int getTblCustomerid() {
        return tblCustomerid;
    }

    public void setTblCustomerid(int tblCustomerid) {
        this.tblCustomerid = tblCustomerid;
    }
}
