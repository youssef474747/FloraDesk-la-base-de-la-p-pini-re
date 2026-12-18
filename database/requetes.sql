USE floradesk;


-- 1. Afficher les plantes avec leurs catégories, triées par nom.

SELECT plante.nom, categorie.nom
FROM plante
INNER JOIN categorie
ON plante.categorie_id = categorie.id
ORDER BY plante.nom ASC;


-- 2. Afficher les plantes en stock critique.

SELECT *
FROM plante
WHERE stock <= seuil_alerte;


-- 3. Compter les plantes par catégorie, même les catégories vides.

SELECT categorie.nom, COUNT(plante.id)
FROM categorie
LEFT JOIN plante
ON categorie.id = plante.categorie_id
GROUP BY categorie.id, categorie.nom;


-- 4. Calculer la valeur du stock par catégorie.

SELECT categorie.nom, SUM(plante.prix_vente * plante.stock)
FROM categorie
LEFT JOIN plante
ON categorie.id = plante.categorie_id
GROUP BY categorie.id, categorie.nom;


-- 5. Afficher les plantes jamais commandées.

SELECT plante.nom
FROM plante
LEFT JOIN ligne_commande
ON plante.id = ligne_commande.plante_id
WHERE ligne_commande.plante_id IS NULL;


-- 6. Afficher les clients qui n'ont jamais commandé.

SELECT client.nom
FROM client
LEFT JOIN commande
ON client.id = commande.client_id
WHERE commande.id IS NULL;


-- 7. Afficher le détail d'une commande avec les sous-totaux.

SELECT
    plante.nom,
    ligne_commande.quantite,
    ligne_commande.prix_unitaire,
    ligne_commande.quantite * ligne_commande.prix_unitaire AS sous_total
FROM ligne_commande
INNER JOIN plante
ON ligne_commande.plante_id = plante.id
WHERE ligne_commande.commande_id = 1;


-- 8. Calculer le total de chaque commande.

SELECT
    commande.id,
    SUM(ligne_commande.quantite * ligne_commande.prix_unitaire) AS total
FROM commande
INNER JOIN ligne_commande
ON commande.id = ligne_commande.commande_id
GROUP BY commande.id;


-- 9. Calculer le chiffre d'affaires par ville pour les commandes livrées.

SELECT
    client.ville,
    SUM(ligne_commande.quantite * ligne_commande.prix_unitaire) AS chiffre_affaires
FROM client
INNER JOIN commande
ON client.id = commande.client_id
INNER JOIN ligne_commande
ON commande.id = ligne_commande.commande_id
WHERE commande.statut = 'livrée'
GROUP BY client.ville;


-- 10. Afficher les 3 plantes les plus vendues en quantité.

SELECT
    plante.nom,
    SUM(ligne_commande.quantite) AS quantite_vendue
FROM plante
INNER JOIN ligne_commande
ON plante.id = ligne_commande.plante_id
GROUP BY plante.id, plante.nom
ORDER BY quantite_vendue DESC
LIMIT 3;


-- 11. Afficher le fournisseur le moins cher pour chaque plante.

SELECT
    plante.nom,
    fournisseur.nom,
    fournisseur_plante.prix_achat
FROM plante
INNER JOIN fournisseur_plante
ON plante.id = fournisseur_plante.plant_id
INNER JOIN fournisseur
ON fournisseur_plante.fournisseur_id = fournisseur.id
WHERE fournisseur_plante.prix_achat = (
    SELECT MIN(fp.prix_achat)
    FROM fournisseur_plante AS fp
    WHERE fp.plant_id = plante.id
);


-- 12. Calculer la marge de chaque plante.

SELECT
    plante.nom,
    plante.prix_vente - MIN(fournisseur_plante.prix_achat) AS marge
FROM plante
INNER JOIN fournisseur_plante
ON plante.id = fournisseur_plante.plant_id
GROUP BY plante.id, plante.nom, plante.prix_vente;


-- 13. Afficher le client qui a dépensé le plus.

SELECT
    client.nom,
    SUM(ligne_commande.quantite * ligne_commande.prix_unitaire) AS total_depense
FROM client
INNER JOIN commande
ON client.id = commande.client_id
INNER JOIN ligne_commande
ON commande.id = ligne_commande.commande_id
GROUP BY client.id, client.nom
ORDER BY total_depense DESC
LIMIT 1;


-- 14. Créer la vue des plantes en stock critique.

CREATE OR REPLACE VIEW vstockcritique AS
SELECT *
FROM plante
WHERE stock <= seuil_alerte;


-- 15. Ajouter, modifier et supprimer une catégorie.

-- INSERT : ajouter une catégorie.

INSERT INTO categorie (nom)
VALUES ('Categorie test');

-- UPDATE : modifier la catégorie.

UPDATE categorie
SET nom = 'Categorie modifiee'
WHERE nom = 'Categorie test';

-- DELETE : supprimer la catégorie.

DELETE FROM categorie
WHERE nom = 'Categorie modifiee';