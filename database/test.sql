-- test1
SELECT email FROM adherents LIMIT 1;
INSERT INTO adherents(nom, prenom, email, telephone, date_inscription)VALUES('Test', 'User', 'adam.kabbaj@example.com', '0600000000', '2026-12-16');
-- Resultat attendu : ERROR 1062 (Duplicate entry)
-- ====================================================
-- test2
SELECT isbn FROM ouvrage LIMIT 1;
INSERT INTO ouvrage(titre, auteur, annee_publication, isbn, nombre_exemplaires)VALUES
('Test Book', 'Test Author', 2020, '9780062315007', 2);
-- Resultat attendu : ERROR 1062 (Duplicate entry)
-- ====================================================
-- test3
INSERT INTO ouvrage
(titre, auteur, annee_publication, isbn, nombre_exemplaires)
VALUES
('Invalid Book', 'Test Author', 2020, '9999999999999', 0);
-- Resultat attendu : ERROR 3819 (Check constraint violated)
-- ==========================================================
--  test4
DELETE FROM adherents WHERE email = 'test.default@example.com';
INSERT INTO adherents
(nom, prenom, email, telephone, date_inscription)
VALUES
('TestDefault', 'User', 'test.default@example.com', '0600000001', '2026-12-16');
SELECT nom, prenom, statut
FROM adherents
WHERE email = 'test.default@example.com';
DELETE FROM adherents
WHERE email = 'test.default@example.com';
-- Resultat attendu : actif (la ligne de test est supprimee apres verification)
-- =============================================================
-- test5
SELECT a.id_adherent, a.nom, a.prenom
FROM adherents a
INNER JOIN prets p
ON a.id_adherent = p.id_adherent
LIMIT 1;
DELETE FROM adherents
WHERE id_adherent = 1;
-- Resultat attendu : ERROR 1451
-- ==============================================================
-- test6
INSERT INTO prets
(id_adherent, id_ouvrage, date_sortie, date_retour_prevue)
VALUES
(1, 1, '2026-12-20', '2026-12-10');
-- Resultat attendu : ERROR 3819
-- ===========================================================
-- test7
DELETE FROM ouvrage WHERE isbn = '9999999999998';
INSERT INTO ouvrage
(titre, auteur, annee_publication, isbn, nombre_exemplaires)
VALUES
('Cascade Test', 'Test Author', 2020, '9999999999998', 1);
SET @id_ouvrage_cascade = LAST_INSERT_ID();
SELECT @id_ouvrage_cascade AS id_ouvrage_cree;
INSERT INTO ouvrage_categories (id_ouvrage, id_categorie)
VALUES (@id_ouvrage_cascade, 1);
SELECT *
FROM ouvrage_categories
WHERE id_ouvrage = @id_ouvrage_cascade;
DELETE FROM ouvrage
WHERE id_ouvrage = @id_ouvrage_cascade;
SELECT *
FROM ouvrage_categories
WHERE id_ouvrage = @id_ouvrage_cascade;
-- Resultat attendu : la ligne associee dans ouvrage_categories est supprimee automatiquement.
-- Resultat obtenu : Empty set.
-- =======================================================================
-- test8
INSERT INTO ouvrage
(titre, auteur, annee_publication, isbn, nombre_exemplaires)
VALUES
(NULL, 'Test Author', 2020, '9999999999997', 1);
-- Resultat attendu : ERROR 1048 (Column 'titre' cannot be null)
-- ===================================================================
-- test9
INSERT INTO prets
(id_adherent, id_ouvrage, date_sortie, date_retour_prevue)
VALUES
(999, 2, '2026-12-16', '2026-12-30');
-- Resultat attendu : ERROR 1452 (Cannot add or update a child row)
-- ==================================================================
-- test 10
INSERT INTO prets
(id_adherent, id_ouvrage, date_sortie, date_retour_prevue)
VALUES
(1, 999, '2026-12-16', '2026-12-30');
-- Resultat attendu : ERROR 1452 (Cannot add or update a child row)
-- =================================================================
-- test11
DELETE FROM categories WHERE libelle = 'Cascade Test';
INSERT INTO categories (libelle, description)
VALUES ('Cascade Test', 'Categorie temporaire pour test');
SET @id_categorie_cascade = LAST_INSERT_ID();
SELECT @id_categorie_cascade AS id_categorie_creee;
INSERT INTO ouvrage_categories (id_ouvrage, id_categorie)
VALUES (2, @id_categorie_cascade);
SELECT *
FROM ouvrage_categories
WHERE id_categorie = @id_categorie_cascade;
DELETE FROM categories
WHERE id_categorie = @id_categorie_cascade;
SELECT *
FROM ouvrage_categories
WHERE id_categorie = @id_categorie_cascade;
-- Resultat attendu : la ligne associee dans ouvrage_categories est supprimee automatiquement.
-- Resultat obtenu : Empty set.
