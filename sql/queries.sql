-- =====================================================
-- BiblioTech - Requetes SQL
-- Base de donnees : mediatheque
-- =====================================================

USE mediatheque;


-- -----------------------------------------------------
-- QUERY 1 : Afficher les adherents actifs qui ont des
--           prets non encore retournes.
-- -----------------------------------------------------
SELECT
    adherents.nom,
    adherents.prenom,
    ouvrages.titre,
    prets.borrow_date
FROM prets
JOIN adherents
    ON prets.adherents_id = adherents.id
JOIN ouvrages
    ON prets.ouvrages_ISBN = ouvrages.ISBN
WHERE adherents.status = 'active'
  AND prets.return_date IS NULL
ORDER BY prets.borrow_date DESC;


-- -----------------------------------------------------
-- QUERY 2 : Afficher les ouvrages qui n'ont jamais ete
--           empruntes.
-- -----------------------------------------------------
SELECT ouvrages.titre
FROM ouvrages
LEFT JOIN prets
    ON ouvrages.ISBN = prets.ouvrages_ISBN
WHERE prets.id IS NULL;


-- -----------------------------------------------------
-- QUERY 3 : Compter les ouvrages de chaque categorie,
--           y compris les categories sans ouvrage.
-- -----------------------------------------------------
SELECT
    category.libelle,
    COUNT(ouvrages.ISBN) AS total_ouvrages
FROM category
LEFT JOIN ouvrage_categorie
    ON category.id = ouvrage_categorie.category_id
LEFT JOIN ouvrages
    ON ouvrage_categorie.ouvrages_ISBN = ouvrages.ISBN
GROUP BY category.id, category.libelle;


-- -----------------------------------------------------
-- QUERY 4 : Compter le nombre de prets pour chaque
--           adherent, y compris ceux qui n'ont aucun pret.
-- -----------------------------------------------------
SELECT
    adherents.id,
    adherents.nom,
    adherents.prenom,
    COUNT(prets.id) AS total_emprunts
FROM adherents
LEFT JOIN prets
    ON adherents.id = prets.adherents_id
GROUP BY
    adherents.id,
    adherents.nom,
    adherents.prenom;


-- -----------------------------------------------------
-- QUERY 5 : Compter les ouvrages par categorie.
--           Les categories sans ouvrage ne sont pas affichees.
-- -----------------------------------------------------
SELECT
    COUNT(ouvrages.ISBN) AS total_ouvrages,
    category.libelle
FROM category
JOIN ouvrage_categorie
    ON ouvrage_categorie.category_id = category.id
JOIN ouvrages
    ON ouvrage_categorie.ouvrages_ISBN = ouvrages.ISBN
GROUP BY category.id, category.libelle;


-- -----------------------------------------------------
-- QUERY 6 : Afficher uniquement les categories qui
--           possedent plus de 3 ouvrages.
-- -----------------------------------------------------
SELECT
    COUNT(ouvrages.ISBN) AS total_ouvrages,
    category.libelle
FROM category
JOIN ouvrage_categorie
    ON ouvrage_categorie.category_id = category.id
JOIN ouvrages
    ON ouvrage_categorie.ouvrages_ISBN = ouvrages.ISBN
GROUP BY category.id, category.libelle
HAVING COUNT(ouvrages.ISBN) > 3;


-- -----------------------------------------------------
-- QUERY 7 : Compter les ouvrages par categorie et
--           trier les categories de la plus grande a la plus petite.
--           Les categories sans ouvrage restent affichees.
-- -----------------------------------------------------
SELECT
    COUNT(ouvrages.ISBN) AS total_ouvrages,
    category.libelle
FROM category
LEFT JOIN ouvrage_categorie
    ON ouvrage_categorie.category_id = category.id
LEFT JOIN ouvrages
    ON ouvrage_categorie.ouvrages_ISBN = ouvrages.ISBN
GROUP BY category.id, category.libelle
ORDER BY total_ouvrages DESC;


-- -----------------------------------------------------
-- QUERY 8 : Afficher les ouvrages dont la quantite est
--           superieure a la quantite moyenne.
-- -----------------------------------------------------
SELECT *
FROM ouvrages
WHERE quantity > (
    SELECT AVG(quantity)
    FROM ouvrages
);


-- -----------------------------------------------------
-- QUERY 9 : Calculer le nombre total d'exemplaires
--           disponibles dans la collection (somme des quantites).
-- -----------------------------------------------------
SELECT SUM(quantity) AS total_exemplaires
FROM ouvrages;


-- -----------------------------------------------------
-- QUERY 10 : Afficher les 5 ouvrages qui ont la plus
--            grande quantite en stock.
-- -----------------------------------------------------
SELECT
    titre,
    quantity
FROM ouvrages
ORDER BY quantity DESC
LIMIT 5 ;