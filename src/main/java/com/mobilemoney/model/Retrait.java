package com.mobilemoney.model;
import java.sql.Timestamp;

public class Retrait {
    private int idRet;
    private String numtel;
    private int montant;
    private Timestamp date;

    public Retrait() {}

    public int getIdRet() { return idRet; }
    public void setIdRet(int idRet) { this.idRet = idRet; }
    public String getNumtel() { return numtel; }
    public void setNumtel(String numtel) { this.numtel = numtel; }
    public int getMontant() { return montant; }
    public void setMontant(int montant) { this.montant = montant; }
    public Timestamp getDate() { return date; }
    public void setDate(Timestamp date) { this.date = date; }

    // Helper methods for generic display
    public String getType() { return "Retrait"; }
    public int getId() { return idRet; }
    public String getClient() { return numtel; }
    public String getTarget() { return "-"; }
}
