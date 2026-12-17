INSERT  INTO adherents (
    nom,
    prenom,
    email,
    telephone,
    status,
    date_inscription
)
VALUES                 ('Alami', 'Ahmed', 'ahmed.alami@example.com', '0612345678', 'active', '2026-01-10'),
                       ('Bennani', 'Salma', 'salma.bennani@example.com', '0623456789', 'active', '2026-02-15'),
                       ('Idrissi', 'Youssef', 'youssef.idrissi@example.com', '0634567890', 'active', '2026-03-20'),
                       ('Amrani', 'Fatima', 'fatima.amrani@example.com', '0645678901', 'suspended', '2026-04-05'),
                       ('Tazi', 'Omar', 'omar.tazi@example.com', '0656789012', 'active', '2026-04-18'),
                       ('Fassi', 'Meryem', 'meryem.fassi@example.com', '0667890123', 'active', '2026-05-12'),
                       ('Naciri', 'Hamza', 'hamza.naciri@example.com', '0678901234', 'suspended', '2026-06-01'),
                       ('Berrada', 'Imane', 'imane.berrada@example.com', '0689012345', 'active', '2026-07-09'),
                       ('Chraibi', 'Anas', 'anas.chraibi@example.com', '0690123456', 'active', '2026-08-14'),
                       ('Mansouri', 'Sara', 'sara.mansouri@example.com', '0601234567', 'active', '2026-09-22');

INSERT  INTO ouvrages (
    ISBN,
    titre,
    auteur,
    annee,
    quantity
)
VALUES                ('9780140449136', 'The Odyssey', 'Homer', 1996, 5),
                      ('9780141439518', 'Pride and Prejudice', 'Jane Austen', 2003, 4),
                      ('9780451524935', '1984', 'George Orwell', 1949, 7),
                      ('9780061120084', 'To Kill a Mockingbird', 'Harper Lee', 1960, 3),
                      ('9780743273565', 'The Great Gatsby', 'F. Scott Fitzgerald', 1925, 6),
                      ('9780141439600', 'Jane Eyre', 'Charlotte Bronte', 1847, 2),
                      ('9780140449266', 'The Republic', 'Plato', 1992, 4),
                      ('9780262033848', 'Introduction to Algorithms', 'Thomas Cormen', 2009, 3),
                      ('9780132350884', 'Clean Code', 'Robert Martin', 2008, 5),
                      ('9780134685991', 'Effective Java', 'Joshua Bloch', 2017, 2),
                      ('9780596007126', 'Head First Design Patterns', 'Eric Freeman', 2004, 4),
                      ('9781491950296', 'Learning Python', 'Mark Lutz', 2013, 3),
                      ('9780131103627', 'The C Programming Language', 'Brian Kernighan', 1988, 2),
                      ('9780201633610', 'Design Patterns', 'Erich Gamma', 1994, 4),
                      ('9780307474278', 'The Da Vinci Code', 'Dan Brown', 2003, 6),
                      ('9780439139601', 'Harry Potter and the Goblet of Fire', 'J.K. Rowling', 2000, 8),
                      ('9780143127741', 'Sapiens', 'Yuval Noah Harari', 2011, 5),
                      ('9780307887443', 'The Lean Startup', 'Eric Ries', 2011, 3),
                      ('9780735211292', 'Atomic Habits', 'James Clear', 2018, 0),
                      ('9780062315007', 'The Alchemist', 'Paulo Coelho', 1988, 1);

INSERT  INTO category (
    libelle,
    description
)
VALUES                ('Informatique', 'Livres informatiques'),
                      ('Littérature', 'Romans et récits'),
                      ('Histoire', 'Livres historiques'),
                      ('Sciences', 'Livres scientifiques'),
                      ('Développement personnel', 'Livres de développement personnel');

INSERT  INTO ouvrage_categorie (
    category_id,
    ouvrages_ISBN
)
VALUES                         (1, '9780262033848'),
                               (1, '9780132350884'),
                               (1, '9780134685991'),
                               (1, '9780596007126'),
                               (1, '9781491950296'),
                               (1, '9780131103627'),
                               (1, '9780201633610'),
                               (2, '9780140449136'),
                               (2, '9780141439518'),
                               (2, '9780451524935'),
                               (2, '9780061120084'),
                               (2, '9780743273565'),
                               (2, '9780141439600'),
                               (2, '9780307474278'),
                               (2, '9780439139601'),
                               (3, '9780140449266'),
                               (3, '9780143127741'),
                               (4, '9780140449266'),
                               (5, '9780307887443'),
                               (5, '9780735211292'),
                               (5, '9780062315007');

INSERT INTO prets (
    adherents_id,
    ouvrages_ISBN,
    borrow_date,
    due_date,
    return_date
)
VALUES
(1, '9780140449136', '2026-01-05', '2026-01-19', '2026-01-15'),
(2, '9780141439518', '2026-02-10', '2026-02-24', '2026-02-20'),
(3, '9780262033848', '2026-03-01', '2026-03-15', NULL),
(4, '9780451524935', '2026-03-10', '2026-03-24', NULL),
(5, '9780132350884', '2026-04-01', '2026-04-15', '2026-04-12'),
(6, '9780061120084', '2026-04-10', '2026-04-24', NULL),
(7, '9780596007126', '2026-05-01', '2026-05-15', '2026-05-20'),
(8, '9780743273565', '2026-06-01', '2026-06-15', '2026-06-10'),
(9, '9781491950296', '2026-07-01', '2026-07-15', NULL),
(10, '9780307474278', '2026-08-01', '2026-08-15', '2026-08-14'),
(1, '9780439139601', '2026-09-01', '2026-09-15', NULL),
(2, '9780143127741', '2026-10-01', '2026-10-15', NULL),
(3, '9780201633610', '2026-11-01', '2026-11-15', '2026-11-18'),
(5, '9780307887443', '2026-12-01', '2026-12-15', NULL),
(6, '9780735211292', '2026-12-05', '2026-12-19', NULL);
