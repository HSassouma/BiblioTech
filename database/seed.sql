use bibliotech;
INSERT INTO adherents
(nom, prenom, email, telephone, statut, date_inscription)
VALUES
('Alaoui', 'Youssef', 'youssef.alaoui@example.com', '0612345678', 'actif', '2026-01-10'),
('Bennani', 'Sara', 'sara.bennani@example.com', '0623456789', 'actif', '2026-02-15'),
('El Amrani', 'Omar', 'omar.amrani@example.com', '0634567890', 'actif', '2026-03-20'),
('Idrissi', 'Salma', 'salma.idrissi@example.com', '0645678901', 'suspendu', '2026-04-05'),
('Tazi', 'Hamza', 'hamza.tazi@example.com', '0656789012', 'actif', '2026-04-18'),
('Fassi', 'Imane', 'imane.fassi@example.com', '0667890123', 'actif', '2026-05-12'),
('Berrada', 'Anas', 'anas.berrada@example.com', '0678901234', 'actif', '2026-05-25'),
('Chraibi', 'Meryem', 'meryem.chraibi@example.com', '0689012345', 'suspendu', '2026-06-08'),
('Ouazzani', 'Mehdi', 'mehdi.ouazzani@example.com', '0690123456', 'actif', '2026-06-19'),
('Lahlou', 'Nour', 'nour.lahlou@example.com', '0601234567', 'actif', '2026-07-03'),
('Kabbaj', 'Adam', 'adam.kabbaj@example.com', '0613456789', 'actif', '2026-07-15'),
('Zerouali', 'Aya', 'aya.zerouali@example.com', '0624567890', 'actif', '2026-08-01'),
('El Fadili', 'Rayan', 'rayan.fadili@example.com', '0635678901', 'suspendu', '2026-08-14'),
('Mansouri', 'Lina', 'lina.mansouri@example.com', '0646789012', 'actif', '2026-09-02'),
('Boukili', 'Amine', 'amine.boukili@example.com', '0657890123', 'actif', '2026-09-20');

INSERT INTO ouvrage
(titre, auteur, annee_publication, isbn, nombre_exemplaires)
VALUES
('Le Petit Prince', 'Antoine de Saint-Exupery', 1943, '9780156012195', 5),
('L Etranger', 'Albert Camus', 1942, '9782070360024', 3),
('Les Miserables', 'Victor Hugo', 1862, '9782070409228', 4),
('1984', 'George Orwell', 1949, '9780451524935', 6),
('L Alchimiste', 'Paulo Coelho', 1988, '9780062315007', 2),
('Clean Code', 'Robert C Martin', 2008, '9780132350884', 3),
('The Pragmatic Programmer', 'David Thomas', 1999, '9780135957059', 2),
('JavaScript The Good Parts', 'Douglas Crockford', 2008, '9780596517748', 4),
('Python Crash Course', 'Eric Matthes', 2019, '9781593279288', 3),
('Database System Concepts', 'Abraham Silberschatz', 2019, '9780078022159', 2),
('Sapiens', 'Yuval Noah Harari', 2011, '9780062316097', 5),
('A Brief History of Time', 'Stephen Hawking', 1988, '9780553380163', 3),
('The Art of War', 'Sun Tzu', 2000, '9781590302255', 4),
('Atomic Habits', 'James Clear', 2018, '9780735211292', 6),
('Think and Grow Rich', 'Napoleon Hill', 1937, '9781585424337', 2),
('The Republic', 'Plato', 2000, '9780140455113', 3),
('Meditations', 'Marcus Aurelius', 180, '9780140449334', 2),
('Introduction to Algorithms', 'Thomas Cormen', 2022, '9780262046305', 3),
('Deep Work', 'Cal Newport', 2016, '9781455586691', 4),
('The Psychology of Money', 'Morgan Housel', 2020, '9780857197689', 3);

INSERT INTO prets
(id_adherent, id_ouvrage, date_sortie, date_retour_prevue, date_retour_reelle)
VALUES
(1, 1, '2026-10-01', '2026-10-15', '2026-10-12'),
(2, 2, '2026-10-05', '2026-10-19', '2026-10-18'),
(3, 3, '2026-10-10', '2026-10-24', '2026-10-20'),
(5, 6, '2026-10-15', '2026-10-29', '2026-10-28'),
(6, 7, '2026-10-20', '2026-11-03', '2026-10-30'),
(7, 4, '2026-10-01', '2026-10-15', '2026-10-20'),
(9, 8, '2026-10-05', '2026-10-19', '2026-10-25'),
(10, 11, '2026-10-10', '2026-10-24', '2026-10-29'),
(11, 13, '2026-10-15', '2026-10-29', '2026-11-02'),
(12, 5, '2026-11-01', '2026-11-15', NULL),
(14, 9, '2026-11-10', '2026-11-24', NULL),
(15, 10, '2026-11-20', '2026-12-04', NULL),
(1, 14, '2026-12-10', '2026-12-24', NULL),
(2, 18, '2026-12-12', '2026-12-26', NULL),
(3, 19, '2026-12-14', '2026-12-28', NULL);

INSERT INTO categories (libelle, description) VALUES
('Roman', 'Romans litteraires et historiques'),
('Science', 'Ouvrages scientifiques'),
('Informatique', 'Programmation et technologies'),
('Histoire', 'Livres historiques'),
('Developpement', 'Developpement personnel'),
('Philosophie', 'Ouvrages de philosophie et reflexion');

INSERT INTO ouvrage_categories (id_ouvrage, id_categorie) VALUES
(1, 1), (1, 5),
(2, 1), (2, 6),
(3, 1), (3, 4),
(4, 1), (4, 6),
(5, 1), (5, 5),
(6, 3),
(7, 3),
(8, 3),
(9, 3),
(10, 3),
(11, 4), (11, 2),
(12, 2),
(13, 4), (13, 6),
(14, 5),
(15, 5),
(16, 6),
(17, 6),
(18, 3),
(19, 5),
(20, 5);
