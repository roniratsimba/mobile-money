-- Script de création de la base de données PostgreSQL
-- Utilisateur: postgres, Mot de passe: roni123

CREATE DATABASE mobile_money;

\c mobile_money;

-- Table CLIENT
CREATE TABLE CLIENT (
    numtel VARCHAR(10) PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    sexe VARCHAR(10) CHECK (sexe IN ('Masculin', 'Féminin', 'Feminin')),
    age INT,
    solde INT DEFAULT 0,
    mail VARCHAR(100)
);

-- Table FRAIS_ENVOI
CREATE TABLE FRAIS_ENVOI (
    idEnv SERIAL PRIMARY KEY,
    montant1 INT NOT NULL,
    montant2 INT NOT NULL,
    frais_env INT NOT NULL
);

-- Table FRAIS_RECEP
CREATE TABLE FRAIS_RECEP (
    idRec SERIAL PRIMARY KEY,
    montant1 INT NOT NULL,
    montant2 INT NOT NULL,
    frais_rec INT NOT NULL
);

-- Table ENVOI
CREATE TABLE ENVOI (
    idEnv SERIAL PRIMARY KEY,
    numEnvoyeur VARCHAR(10) REFERENCES CLIENT(numtel),
    numRecepteur VARCHAR(10) REFERENCES CLIENT(numtel),
    montant INT NOT NULL,
    date_envoi TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    payer_frais_retrait BOOLEAN DEFAULT FALSE,
    raison VARCHAR(255)
);

-- Table RETRAIT
CREATE TABLE RETRAIT (
    idrecep SERIAL PRIMARY KEY,
    numtel VARCHAR(10) REFERENCES CLIENT(numtel),
    montant INT NOT NULL,
    daterecep TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insertion de données de test pour les frais
INSERT INTO FRAIS_ENVOI (montant1, montant2, frais_env) VALUES 
(0, 10000, 100),
(10001, 50000, 250),
(50001, 100000, 400),
(100001, 1000000, 1000);

INSERT INTO FRAIS_RECEP (montant1, montant2, frais_rec) VALUES 
(0, 10000, 50),
(10001, 50000, 150),
(50001, 100000, 300),
(100001, 1000000, 800);
