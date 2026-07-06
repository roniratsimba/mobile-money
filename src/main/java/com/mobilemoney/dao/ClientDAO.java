package com.mobilemoney.dao;

import com.mobilemoney.model.Client;
import com.mobilemoney.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object pour la gestion des clients.
 * Effectue les opérations CRUD (Create, Read, Update, Delete) sur la table CLIENT.
 */
public class ClientDAO {

    /**
     * Ajoute un nouveau client dans la base de données.
     */
    public void addClient(Client client) throws SQLException {
        String query = "INSERT INTO CLIENT (numtel, nom, sexe, age, solde, mail) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, client.getNumtel());
            ps.setString(2, client.getNom());
            ps.setString(3, client.getSexe());
            ps.setInt(4, client.getAge());
            ps.setInt(5, client.getSolde());
            ps.setString(6, client.getMail());
            ps.executeUpdate();
        }
    }

    /**
     * Récupère la liste de tous les clients, triée par nom.
     */
    public List<Client> getAllClients() throws SQLException {
        List<Client> clients = new ArrayList<>();
        String query = "SELECT * FROM CLIENT ORDER BY nom";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {
            while (rs.next()) {
                clients.add(mapToClient(rs));
            }
        }
        return clients;
    }

    /**
     * Recherche un client par son numéro de téléphone.
     */
    public Client getClientByNum(String numtel) throws SQLException {
        String query = "SELECT * FROM CLIENT WHERE numtel = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, numtel);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapToClient(rs);
            }
        }
        return null; // Retourne null si aucun client n'est trouvé
    }

    /**
     * Recherche des clients par nom ou numéro de téléphone (recherche floue).
     */
    public List<Client> searchClients(String keyword) throws SQLException {
        List<Client> clients = new ArrayList<>();
        String query = "SELECT * FROM CLIENT WHERE nom ILIKE ? OR numtel LIKE ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    clients.add(mapToClient(rs));
                }
            }
        }
        return clients;
    }

    /**
     * Met à jour les informations d'un client existant.
     */
    public void updateClient(Client client) throws SQLException {
        String query = "UPDATE CLIENT SET nom=?, sexe=?, age=?, solde=?, mail=? WHERE numtel=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, client.getNom());
            ps.setString(2, client.getSexe());
            ps.setInt(3, client.getAge());
            ps.setInt(4, client.getSolde());
            ps.setString(5, client.getMail());
            ps.setString(6, client.getNumtel());
            ps.executeUpdate();
        }
    }

    /**
     * Supprime un client de la base de données.
     */
    public void deleteClient(String numtel) throws SQLException {
        String query = "DELETE FROM CLIENT WHERE numtel=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setString(1, numtel);
            ps.executeUpdate();
        }
    }

    /**
     * Compte le nombre total de clients enregistrés.
     */
    public int getCountClients() throws SQLException {
        String query = "SELECT COUNT(*) FROM CLIENT";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }

    /**
     * Calcule la somme totale des soldes de tous les clients.
     */
    public long getSumBalances() throws SQLException {
        String query = "SELECT SUM(solde) FROM CLIENT";
        try (Connection conn = DBConnection.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(query)) {
            if (rs.next()) return rs.getLong(1);
        }
        return 0;
    }

    /**
     * Utilitaire interne pour mapper un ResultSet en objet Client.
     */
    private Client mapToClient(ResultSet rs) throws SQLException {
        return new Client(
            rs.getString("numtel"),
            rs.getString("nom"),
            rs.getString("sexe"),
            rs.getInt("age"),
            rs.getInt("solde"),
            rs.getString("mail")
        );
    }
}

