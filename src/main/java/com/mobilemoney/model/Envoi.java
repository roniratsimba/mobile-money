package com.mobilemoney.model;
import java.sql.Timestamp;

public class Envoi {
    private int idEnv;
    private String numEnvoyeur;
    private String numRecepteur;
    private int montant;
    private Timestamp date;
    private boolean payer_frais_retrait;
    private String raison;

    public Envoi() {}

    public int getIdEnv() { return idEnv; }
    public void setIdEnv(int idEnv) { this.idEnv = idEnv; }
    public String getNumEnvoyeur() { return numEnvoyeur; }
    public void setNumEnvoyeur(String numEnvoyeur) { this.numEnvoyeur = numEnvoyeur; }
    public String getNumRecepteur() { return numRecepteur; }
    public void setNumRecepteur(String numRecepteur) { this.numRecepteur = numRecepteur; }
    public int getMontant() { return montant; }
    public void setMontant(int montant) { this.montant = montant; }
    public Timestamp getDate() { return date; }
    public void setDate(Timestamp date) { this.date = date; }
    public boolean isPayer_frais_retrait() { return payer_frais_retrait; }
    public void setPayer_frais_retrait(boolean payer_frais_retrait) { this.payer_frais_retrait = payer_frais_retrait; }
    public String getRaison() { return raison; }
    public void setRaison(String raison) { this.raison = raison; }

    // Helper methods for generic display
    public String getType() { return "Envoi"; }
    public int getId() { return idEnv; }
    public String getClient() { return numEnvoyeur; }
    public String getTarget() { return numRecepteur; }
}
