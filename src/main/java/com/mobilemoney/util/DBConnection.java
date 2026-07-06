package com.mobilemoney.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Utilitaire pour la gestion de la connexion à la base de données PostgreSQL.
 */
public class DBConnection {
    // Configuration de la base de données (PostgreSQL par défaut)
    private static final String URL = "jdbc:postgresql://localhost:5432/mobile_money";
    private static final String USER = "postgres";
    private static final String PASSWORD = "roni123";

    static {
        try {
            // Chargement explicite du driver JDBA pour PostgreSQL
            Class.forName("org.postgresql.Driver");
        } catch (ClassNotFoundException e) {
            System.err.println("Erreur: Driver JDBC PostgreSQL non trouvé.");
            e.printStackTrace();
        }
    }

    /**
     * Établit et retourne une connexion active à la base de données.
     * @return Connection JDBC
     * @throws SQLException si la connexion échoue
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}

