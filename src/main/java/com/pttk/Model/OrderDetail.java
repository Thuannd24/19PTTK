package com.pttk.Model;

public class OrderDetail {
    private int id;
    private int quantity;
    private int tblOrderid;
    private int tblDishid;

    public OrderDetail() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public int getTblOrderid() {
        return tblOrderid;
    }

    public void setTblOrderid(int tblOrderid) {
        this.tblOrderid = tblOrderid;
    }

    public int getTblDishid() {
        return tblDishid;
    }

    public void setTblDishid(int tblDishid) {
        this.tblDishid = tblDishid;
    }
}
