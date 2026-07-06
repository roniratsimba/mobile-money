package com.mobilemoney.dao;

import com.mobilemoney.model.FraisEnvoi;
import com.mobilemoney.model.FraisRecep;
import com.mobilemoney.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object pour la gestion des frais d'envoi et de retrait.
 */
public class FraisDAO {

    /**
     * Récupère tous les paliers de frais d'envoi.
     */
    public List<FraisEnvoi> getAllFraisEnvoi() throws SQLException {
        List<FraisEnvoi> list = new ArrayList<>();
        String query = "SELECT * FROM FRAIS_ENVOI ORDER BY montant1";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {
            while (rs.next()) {
                list.add(new FraisEnvoi(rs.getInt("idEnv"), rs.getInt("montant1"), rs.getInt("montant2"), rs.getInt("frais_env")));
            }
        }
        return list;
    }

    /**
     * Met à jour un palier de frais d'envoi.
     */
    public void updateFraisEnvoi(FraisEnvoi f) throws SQLException {
        String query = "UPDATE FRAIS_ENVOI SET montant1=?, montant2=?, frais_env=? WHERE idEnv=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, f.getMontant1());
            ps.setInt(2, f.getMontant2());
            ps.setInt(3, f.getFrais_env());
            ps.setInt(4, f.getIdEnv());
            ps.executeUpdate();
        }
    }

    /**
     * Récupère le montant des frais d'envoi pour un montant donné.
     */
    public int getFraisEnvoiForAmount(int amount) throws SQLException {
        String query = "SELECT frais_env FROM FRAIS_ENVOI WHERE ? BETWEEN montant1 AND montant2";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, amount);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("frais_env");
            }
        }
        return 0; // Valeur par défaut si aucun palier ne correspond
    }

    /**
     * Récupère tous les paliers de frais de retrait.
     */
    public List<FraisRecep> getAllFraisRecep() throws SQLException {
        List<FraisRecep> list = new ArrayList<>();
        String query = "SELECT * FROM FRAIS_RECEP ORDER BY montant1";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {
            while (rs.next()) {
                list.add(new FraisRecep(rs.getInt("idRec"), rs.getInt("montant1"), rs.getInt("montant2"), rs.getInt("frais_rec")));
            }
        }
        return list;
    }

    /**
     * Met à jour un palier de frais de retrait.
     */
    public void updateFraisRecep(FraisRecep f) throws SQLException {
        String query = "UPDATE FRAIS_RECEP SET montant1=?, montant2=?, frais_rec=? WHERE idRec=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, f.getMontant1());
            ps.setInt(2, f.getMontant2());
            ps.setInt(3, f.getFrais_rec());
            ps.setInt(4, f.getIdRec());
            ps.executeUpdate();
        }
    }

    /**
     * Récupère le montant des frais de retrait pour un montant donné.
     */
    public int getFraisRecepForAmount(int amount) throws SQLException {
        String query = "SELECT frais_rec FROM FRAIS_RECEP WHERE ? BETWEEN montant1 AND montant2";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, amount);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getInt("frais_rec");
            }
        }
        return 0;
    }
}
