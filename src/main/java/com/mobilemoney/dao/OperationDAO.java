package com.mobilemoney.dao;

import com.mobilemoney.model.Envoi;
import com.mobilemoney.model.Retrait;
import com.mobilemoney.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object pour la gestion des opérations (Envois et Retraits).
 * Gère les transactions atomiques et le calcul du chiffre d'affaires.
 */
public class OperationDAO {

    private FraisDAO fraisDAO = new FraisDAO();

    /**
     * Enregistre un envoi d'argent entre deux clients.
     * Cette opération est transactionnelle : elle déduit le montant de l'envoyeur (avec frais)
     * et crédite le récepteur tout en logguant l'opération.
     */
    public void logEnvoi(Envoi envoi) throws SQLException {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Début de transaction

            // 1. Calcul des frais applicables
            int fraisEnvoi = fraisDAO.getFraisEnvoiForAmount(envoi.getMontant());
            int fraisRetrait = envoi.isPayer_frais_retrait() ? fraisDAO.getFraisRecepForAmount(envoi.getMontant()) : 0;
            int totalADeduire = envoi.getMontant() + fraisEnvoi + fraisRetrait;

            // 2. Vérification de la solvabilité de l'envoyeur
            String checkSolde = "SELECT solde FROM CLIENT WHERE numtel = ?";
            try (PreparedStatement psCheck = conn.prepareStatement(checkSolde)) {
                psCheck.setString(1, envoi.getNumEnvoyeur());
                ResultSet rs = psCheck.executeQuery();
                if (rs.next() && rs.getInt("solde") < totalADeduire) {
                    throw new SQLException("Solde insuffisant pour couvrir le montant et les frais (" + totalADeduire + " Ar)");
                }
            }

            // 3. Débit de l'envoyeur
            String deduitEnv = "UPDATE CLIENT SET solde = solde - ? WHERE numtel = ?";
            try (PreparedStatement psDeduit = conn.prepareStatement(deduitEnv)) {
                psDeduit.setInt(1, totalADeduire);
                psDeduit.setString(2, envoi.getNumEnvoyeur());
                psDeduit.executeUpdate();
            }

            // 4. Crédit du récepteur
            String ajoutRec = "UPDATE CLIENT SET solde = solde + ? WHERE numtel = ?";
            try (PreparedStatement psAjout = conn.prepareStatement(ajoutRec)) {
                psAjout.setInt(1, envoi.getMontant());
                psAjout.setString(2, envoi.getNumRecepteur());
                psAjout.executeUpdate();
            }

            // 5. Archivage de l'opération d'envoi
            String insertEnvoi = "INSERT INTO ENVOI (numEnvoyeur, numRecepteur, montant, payer_frais_retrait, raison) VALUES (?, ?, ?, ?, ?)";
            try (PreparedStatement psInsert = conn.prepareStatement(insertEnvoi)) {
                psInsert.setString(1, envoi.getNumEnvoyeur());
                psInsert.setString(2, envoi.getNumRecepteur());
                psInsert.setInt(3, envoi.getMontant());
                psInsert.setBoolean(4, envoi.isPayer_frais_retrait());
                psInsert.setString(5, envoi.getRaison());
                psInsert.executeUpdate();
            }

            conn.commit(); // Validation de la transaction
        } catch (SQLException e) {
            if (conn != null) conn.rollback(); // Annulation en cas d'erreur
            throw e;
        } finally {
            if (conn != null) conn.close();
        }
    }

    /**
     * Enregistre un retrait d'argent effectué par un client auprès d'un agent.
     */
    public void logRetrait(Retrait retrait) throws SQLException {
        Connection conn = null;
        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            // Calcul des frais de retrait
            int fraisRetrait = fraisDAO.getFraisRecepForAmount(retrait.getMontant());
            int totalADeduire = retrait.getMontant() + fraisRetrait;

            // Vérification solde
            String checkSolde = "SELECT solde FROM CLIENT WHERE numtel = ?";
            try (PreparedStatement psCheck = conn.prepareStatement(checkSolde)) {
                psCheck.setString(1, retrait.getNumtel());
                ResultSet rs = psCheck.executeQuery();
                if (rs.next() && rs.getInt("solde") < totalADeduire) {
                    throw new SQLException("Solde insuffisant pour le retrait et les frais (" + totalADeduire + " Ar)");
                }
            }

            // Débit du compte client
            String deduit = "UPDATE CLIENT SET solde = solde - ? WHERE numtel = ?";
            try (PreparedStatement ps = conn.prepareStatement(deduit)) {
                ps.setInt(1, totalADeduire);
                ps.setString(2, retrait.getNumtel());
                int rows = ps.executeUpdate();
                if (rows == 0) throw new SQLException("Client introuvable");
            }

            // Journalisation du retrait
            String insert = "INSERT INTO RETRAIT (numtel, montant) VALUES (?, ?)";
            try (PreparedStatement ps = conn.prepareStatement(insert)) {
                ps.setString(1, retrait.getNumtel());
                ps.setInt(2, retrait.getMontant());
                ps.executeUpdate();
            }

            conn.commit();
        } catch (SQLException e) {
            if (conn != null) conn.rollback();
            throw e;
        } finally {
            if (conn != null) conn.close();
        }
    }

    /**
     * Calcule le gain total cumulé par l'établissement (somme de tous les frais).
     */
    public long getTotalRevenue() throws SQLException {
        String query = "SELECT " +
            "(SELECT COALESCE(SUM(f.frais_env), 0) FROM ENVOI e JOIN FRAIS_ENVOI f ON e.montant BETWEEN f.montant1 AND f.montant2) + " +
            "(SELECT COALESCE(SUM(fr.frais_rec), 0) FROM ENVOI e JOIN FRAIS_RECEP fr ON e.montant BETWEEN fr.montant1 AND fr.montant2 WHERE e.payer_frais_retrait = true) + " +
            "(SELECT COALESCE(SUM(fr.frais_rec), 0) FROM RETRAIT r JOIN FRAIS_RECEP fr ON r.montant BETWEEN fr.montant1 AND fr.montant2) as total";
        
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {
            if (rs.next()) return rs.getLong("total");
        }
        return 0;
    }

    /**
     * Compte le nombre total d'opérations effectuées ce jour.
     */
    public int getTodayOperationsCount() throws SQLException {
        String query = "SELECT " +
            "(SELECT COUNT(*) FROM ENVOI WHERE date_envoi::date = CURRENT_DATE) + " +
            "(SELECT COUNT(*) FROM RETRAIT WHERE daterecep::date = CURRENT_DATE) as total";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {
            if (rs.next()) return rs.getInt("total");
        }
        return 0;
    }

    /**
     * Calcule le gain généré pour la journée en cours.
     */
    public long getTodayRevenue() throws SQLException {
        String query = "SELECT " +
            "(SELECT COALESCE(SUM(f.frais_env), 0) FROM ENVOI e JOIN FRAIS_ENVOI f ON e.montant BETWEEN f.montant1 AND f.montant2 WHERE e.date_envoi::date = CURRENT_DATE) + " +
            "(SELECT COALESCE(SUM(fr.frais_rec), 0) FROM ENVOI e JOIN FRAIS_RECEP fr ON e.montant BETWEEN fr.montant1 AND fr.montant2 WHERE e.payer_frais_retrait = true AND e.date_envoi::date = CURRENT_DATE) + " +
            "(SELECT COALESCE(SUM(fr.frais_rec), 0) FROM RETRAIT r JOIN FRAIS_RECEP fr ON r.montant BETWEEN fr.montant1 AND fr.montant2 WHERE r.daterecep::date = CURRENT_DATE) as total";
        
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {
            if (rs.next()) return rs.getLong("total");
        }
        return 0;
    }

    /**
     * Récupère toutes les opérations d'un client pour un mois et une année donnés.
     * Utilisé pour la génération du relevé PDF.
     */
    public ResultSet getClientOperationsMonth(String numtel, String month, String year) throws SQLException {
        Connection conn = DBConnection.getConnection();
        String query = "SELECT date_envoi as op_date, 'Envoi vers ' || numRecepteur || ' (' || raison || ')' as raison, montant as debit, 0 as credit FROM ENVOI WHERE numEnvoyeur = ? AND EXTRACT(MONTH FROM date_envoi) = ? AND EXTRACT(YEAR FROM date_envoi) = ? " +
                       "UNION ALL " +
                       "SELECT date_envoi as op_date, 'Réception de ' || numEnvoyeur as raison, 0 as debit, montant as credit FROM ENVOI WHERE numRecepteur = ? AND EXTRACT(MONTH FROM date_envoi) = ? AND EXTRACT(YEAR FROM date_envoi) = ? " +
                       "UNION ALL " +
                       "SELECT daterecep as op_date, 'Retrait d''espèces' as raison, montant as debit, 0 as credit FROM RETRAIT WHERE numtel = ? AND EXTRACT(MONTH FROM daterecep) = ? AND EXTRACT(YEAR FROM daterecep) = ? " +
                       "ORDER BY op_date ASC";
        
        PreparedStatement ps = conn.prepareStatement(query);
        int m = Integer.parseInt(month);
        int y = Integer.parseInt(year);
        ps.setString(1, numtel); ps.setInt(2, m); ps.setInt(3, y);
        ps.setString(4, numtel); ps.setInt(5, m); ps.setInt(6, y);
        ps.setString(7, numtel); ps.setInt(8, m); ps.setInt(9, y);
        
        return ps.executeQuery();
    }
    
    /**
     * Recherche les envois effectués à une date précise.
     */
    public List<Envoi> searchEnvoisByDate(String dateStr) throws SQLException {
        List<Envoi> list = new ArrayList<>();
        String query = "SELECT * FROM ENVOI WHERE date_envoi::date = ?::date ORDER BY date_envoi DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, dateStr);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Envoi e = new Envoi();
                e.setIdEnv(rs.getInt("idEnv"));
                e.setNumEnvoyeur(rs.getString("numEnvoyeur"));
                e.setNumRecepteur(rs.getString("numRecepteur"));
                e.setMontant(rs.getInt("montant"));
                e.setDate(rs.getTimestamp("date_envoi"));
                e.setRaison(rs.getString("raison"));
                list.add(e);
            }
        }
        return list;
    }

    /**
     * Recherche les retraits effectués à une date précise.
     */
    public List<Retrait> searchRetraitsByDate(String dateStr) throws SQLException {
        List<Retrait> list = new ArrayList<>();
        String query = "SELECT * FROM RETRAIT WHERE daterecep::date = ?::date ORDER BY daterecep DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, dateStr);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Retrait r = new Retrait();
                r.setIdRet(rs.getInt("idrecep"));
                r.setNumtel(rs.getString("numtel"));
                r.setMontant(rs.getInt("montant"));
                r.setDate(rs.getTimestamp("daterecep"));
                list.add(r);
            }
        }
        return list;
    }
}

