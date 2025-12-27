-- Script SQL pour créer la base de données et la table produits
-- À exécuter dans phpMyAdmin ou via la ligne de commande MySQL
-- Ce script est automatiquement exécuté lors de l'initialisation du conteneur MySQL Docker

-- Définir le charset par défaut pour la base de données
ALTER DATABASE tp_cookies CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE tp_cookies;

CREATE TABLE IF NOT EXISTS produits (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
    prix DECIMAL(6,2)
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Vider la table avant d'insérer (pour éviter les doublons lors des réinitialisations)
TRUNCATE TABLE produits;

INSERT INTO produits (nom, prix) VALUES
('Casque Bluetooth', 79.99),
('Clavier mecanique', 129.90),
('Souris gamer', 59.99),
('Ecran 27" 144Hz', 299.00),
('Tapis de souris XXL', 24.90);

