package com.mobilemoney.model;

public class FraisEnvoi {
    private int idEnv;
    private int montant1;
    private int montant2;
    private int frais_env;

    public FraisEnvoi() {}

    public FraisEnvoi(int idEnv, int montant1, int montant2, int frais_env) {
        this.idEnv = idEnv;
        this.montant1 = montant1;
        this.montant2 = montant2;
        this.frais_env = frais_env;
    }

    public int getIdEnv() { return idEnv; }
    public void setIdEnv(int idEnv) { this.idEnv = idEnv; }
    public int getMontant1() { return montant1; }
    public void setMontant1(int montant1) { this.montant1 = montant1; }
    public int getMontant2() { return montant2; }
    public void setMontant2(int montant2) { this.montant2 = montant2; }
    public int getFrais_env() { return frais_env; }
    public void setFrais_env(int frais_env) { this.frais_env = frais_env; }
}
