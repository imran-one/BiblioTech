CREATE DATABASE IF NOT EXISTS mediatheque;
USE mediatheque;

create table category(
    id int AUTO_INCREMENT PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL,
    description varchar(300)
);
CREATE TABLE ouvrages (
    ISBN VARCHAR(17) PRIMARY KEY,
    titre VARCHAR(200) NOT NULL,
    auteur VARCHAR(150) NOT NULL,
    annee INT,
    quantity INT DEFAULT 0 CHECK (quantity >= 0)
);
CREATE TABLE adherents (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE,
    telephone VARCHAR(20),
    status ENUM('active','suspended') DEFAULT 'active', 
    date_inscription DATE DEFAULT (CURRENT_DATE)
);
CREATE TABLE ouvrage_categorie (
    category_id INT NOT NULL,
    ouvrages_ISBN VARCHAR(17) NOT NULL,

    FOREIGN KEY (category_id) REFERENCES category(id),

    FOREIGN KEY (ouvrages_ISBN) REFERENCES ouvrages(ISBN),

    PRIMARY KEY (category_id, ouvrages_ISBN)
);
CREATE TABLE prets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    adherents_id INT NOT NULL,
    ouvrages_ISBN VARCHAR(17) NOT NULL,
    borrow_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,

    FOREIGN KEY (adherents_id) REFERENCES adherents(id),
    FOREIGN KEY (ouvrages_ISBN) REFERENCES ouvrages(ISBN),

    CHECK (due_date > borrow_date),
    CHECK (return_date IS NULL OR return_date > borrow_date)
);
