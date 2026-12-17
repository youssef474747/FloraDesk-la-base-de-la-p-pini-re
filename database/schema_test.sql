CREATE DATABASE IF NOT EXISTS floradesk_test;

USE floradesk_test;

CREATE TABLE categorie (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) UNIQUE NOT NULL
);
CREATE TABLE fournisseur(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    nom VARCHAR(100) NOT NULL , 
    ville VARCHAR(100) ,
    telephone VARCHAR(20) 
);
CREATE TABLE client(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    nom VARCHAR(100) NOT NULL ,
    ville VARCHAR(50) ,
    telephone VARCHAR(50) ,
    email VARCHAR(50) NOT NULL UNIQUE 
);
CREATE TABLE plante(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    nom VARCHAR(100) NOT NULL ,
    prix_vente DECIMAL(10,2) NOT NULL ,
    seuil_alerte INT NOT NULL ,
    categorie_id INT NOT NULL ,
    stock INT NOT NULL DEFAULT 0,
    CHECK(prix_vente > 0),
    CHECK(stock >= 0) ,
    FOREIGN KEY (categorie_id )
    REFERENCES categorie(id)
    ON DELETE RESTRICT
);
CREATE TABLE commande(
    id INT AUTO_INCREMENT PRIMARY KEY ,
    date_commande DATE NOT NULL ,
    statut VARCHAR(20) NOT NULL,
    client_id INT NOT NULL,
    CHECK (statut IN ('en attente', 'livrÃ©e', 'annulÃ©e')),

    FOREIGN KEY (client_id)
    REFERENCES client(id)
    ON DELETE RESTRICT
);
CREATE TABLE fournisseur_plante(
    fournisseur_id INT NOT NULL ,
    plant_id INT NOT NULL ,
    prix_achat DECIMAL(10,2) NOT NULL ,
    PRIMARY KEY(fournisseur_id , plant_id),
    CHECK(prix_achat > 0) ,
    FOREIGN KEY (fournisseur_id)
    REFERENCES fournisseur(id),

    FOREIGN KEY (plant_id)
    REFERENCES plante(id)
);
CREATE TABLE ligne_commande(
    commande_id INT NOT NULL,
    plant_id INT NOT NULL ,
    quantite INT NOT NULL ,
    prix_unitaire DECIMAL(10,2) NOT NULL ,
    CHECK(prix_unitaire >0),
    CHECK(quantite >= 1),
    
    PRIMARY KEY(commande_id , plant_id ),

    FOREIGN KEY (commande_id)
    REFERENCES commande(id),

    FOREIGN KEY(plant_id)
    REFERENCES plante(id)

);
