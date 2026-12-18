
USE floradesk;

-- 1. CATEGORIES (5)
INSERT INTO categorie (id, nom) VALUES
(1, 'Interieur'),
(2, 'Exterieur'),
(3, 'Aromatique'),
(4, 'Fruitier'),
(5, 'Grimpante');


-- 2. FOURNISSEURS (4)
INSERT INTO fournisseur (id, nom, ville, telephone) VALUES
(1, 'Pepiniere Atlas', 'Fes', '0612345678'),
(2, 'Green Garden', 'Rabat', '0623456789'),
(3, 'Jardin du Maroc', 'Meknes', '0634567890'),
(4, 'Nature Plus', 'Casablanca', '0645678901');


-- 3. CLIENTS (8)
INSERT INTO client (id, nom, ville, telephone, email) VALUES
(1, 'Ahmed Benali', 'Fes', '0611111111', 'ahmed@gmail.com'),
(2, 'Sara Amrani', 'Rabat', '0622222222', 'sara@gmail.com'),
(3, 'Yassine Alaoui', 'Meknes', '0633333333', 'yassine@gmail.com'),
(4, 'Salma Idrissi', 'Casablanca', '0644444444', 'salma@gmail.com'),
(5, 'Omar Tazi', 'Fes', '0655555555', 'omar@gmail.com'),
(6, 'Nadia Karim', 'Rabat', '0666666666', 'nadia@gmail.com'),
(7, 'Mehdi Fassi', 'Marrakech', '0677777777', 'mehdi@gmail.com'),
(8, 'Imane Saidi', 'Agadir', '0688888888', 'imane@gmail.com');


-- 4. PLANTES (15)
INSERT INTO plante (id, nom, prix_vente, stock, seuil_alerte, categorie_id)
VALUES
(1, 'Monstera', 150.00, 12, 5, 1),
(2, 'Ficus', 120.00, 3, 5, 1),
(3, 'Aloe Vera', 45.00, 20, 5, 1),
(4, 'Cactus', 35.00, 2, 5, 1),
(5, 'Rosier', 80.00, 15, 5, 2),
(6, 'Lavande', 55.00, 4, 5, 3),
(7, 'Menthe', 20.00, 30, 10, 3),
(8, 'Romarin', 30.00, 18, 5, 3),
(9, 'Citronnier', 180.00, 8, 3, 4),
(10, 'Oranger', 160.00, 6, 3, 4),
(11, 'Olivier', 250.00, 10, 3, 4),
(12, 'Jasmin', 65.00, 3, 5, 5),
(13, 'Bougainvillier', 95.00, 7, 5, 5),
(14, 'Hibiscus', 75.00, 14, 5, 2),
(15, 'Dracaena', 110.00, 0, 5, 1);


-- 5. COMMANDES (10)
INSERT INTO commande (id, date_commande, statut, client_id)
VALUES
(1, '2026-11-01', 'livrée', 1),
(2, '2026-11-03', 'livrée', 2),
(3, '2026-11-05', 'en attente', 3),
(4, '2026-11-07', 'livrée', 4),
(5, '2026-11-10', 'annulée', 5),
(6, '2026-11-12', 'en attente', 6),
(7, '2026-11-15', 'livrée', 7),
(8, '2026-11-18', 'en attente', 2),
(9, '2026-11-20', 'annulée', 1),
(10, '2026-11-22', 'livrée', 3);


-- 6. FOURNISSEUR_PLANTE (15 associations minimum)
INSERT INTO fournisseur_plante (fournisseur_id, plant_id, prix_achat)
VALUES
(1, 1, 90.00),
(1, 2, 70.00),
(1, 3, 25.00),
(1, 4, 18.00),
(2, 5, 45.00),
(2, 6, 30.00),
(2, 7, 10.00),
(2, 8, 18.00),
(3, 9, 120.00),
(3, 10, 110.00),
(3, 11, 170.00),
(3, 12, 35.00),
(4, 13, 55.00),
(4, 14, 40.00),
(4, 15, 65.00);


-- 7. LIGNE_COMMANDE (10 lignes minimum)
INSERT INTO ligne_commande (commande_id, plant_id, quantite, prix_unitaire)
VALUES
(1, 1, 2, 150.00),
(2, 2, 1, 120.00),
(3, 3, 3, 45.00),
(4, 4, 2, 35.00),
(5, 5, 1, 80.00),
(6, 6, 2, 55.00),
(7, 7, 4, 20.00),
(8, 8, 2, 30.00),
(9, 9, 1, 180.00),
(10, 10, 1, 160.00);
