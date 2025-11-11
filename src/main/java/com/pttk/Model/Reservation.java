package com.pttk.Model;

import java.sql.Date;

public class Reservation {
    private int id;
    private String status;
    private Date reservationTime;
    private Date createAt;
    private String note;
    private int tblCustomerid;
    private int tblTableid;

    public Reservation() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Date getReservationTime() {
        return reservationTime;
    }

    public void setReservationTime(Date reservationTime) {
        this.reservationTime = reservationTime;
    }

    public Date getCreateAt() {
        return createAt;
    }

    public void setCreateAt(Date createAt) {
        this.createAt = createAt;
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

    public int getTblTableid() {
        return tblTableid;
    }

    public void setTblTableid(int tblTableid) {
        this.tblTableid = tblTableid;
    }
}
