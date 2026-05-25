


CREATE DATABASE IF NOT EXISTS supermarche_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE supermarche_db;


-- TABLE 1 : categorie
CREATE TABLE categorie (
    id_categorie   INT          NOT NULL AUTO_INCREMENT,
    nom_categorie  VARCHAR(100) NOT NULL UNIQUE,
    description    TEXT,
    CONSTRAINT pk_categorie PRIMARY KEY (id_categorie)
);

-- TABLE 2 : fournisseur
CREATE TABLE fournisseur (
    id_fournisseur INT          NOT NULL AUTO_INCREMENT,
    nom            VARCHAR(100) NOT NULL,
    telephone      VARCHAR(20)  NOT NULL UNIQUE,
    email          VARCHAR(100) UNIQUE,
    adresse        VARCHAR(200),
    CONSTRAINT pk_fournisseur PRIMARY KEY (id_fournisseur)
);

-- TABLE 3 : produit
CREATE TABLE produit (
    id_produit     INT            NOT NULL AUTO_INCREMENT,
    nom_produit    VARCHAR(150)   NOT NULL,
    prix_vente     DECIMAL(10,2)  NOT NULL CHECK (prix_vente > 0),
    stock_actuel   INT            NOT NULL DEFAULT 0 CHECK (stock_actuel >= 0),
    id_categorie   INT            NOT NULL,
    id_fournisseur INT,
    CONSTRAINT pk_produit      PRIMARY KEY (id_produit),
    CONSTRAINT fk_prod_cat     FOREIGN KEY (id_categorie)   REFERENCES categorie(id_categorie),
    CONSTRAINT fk_prod_four    FOREIGN KEY (id_fournisseur) REFERENCES fournisseur(id_fournisseur)
);

-- TABLE 4 : client
CREATE TABLE client (
    id_client        INT          NOT NULL AUTO_INCREMENT,
    nom              VARCHAR(100) NOT NULL,
    prenom           VARCHAR(100) NOT NULL,
    telephone        VARCHAR(20)  UNIQUE,
    email            VARCHAR(100) UNIQUE,
    adresse          VARCHAR(200),
    date_inscription DATE         NOT NULL DEFAULT (CURRENT_DATE),
    CONSTRAINT pk_client PRIMARY KEY (id_client)
);

-- TABLE 5 : employe
CREATE TABLE employe (
    id_employe    INT            NOT NULL AUTO_INCREMENT,
    nom           VARCHAR(100)   NOT NULL,
    prenom        VARCHAR(100)   NOT NULL,
    poste         VARCHAR(100)   NOT NULL,
    salaire       DECIMAL(10,2)  NOT NULL CHECK (salaire > 0),
    date_embauche DATE           NOT NULL,
    telephone     VARCHAR(20)    UNIQUE,
    CONSTRAINT pk_employe PRIMARY KEY (id_employe)
);

-- TABLE 6 : vente
CREATE TABLE vente (
    id_vente      INT            NOT NULL AUTO_INCREMENT,
    date_vente    DATETIME       NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_client     INT,
    id_employe    INT            NOT NULL,
    montant_total DECIMAL(10,2)  NOT NULL CHECK (montant_total >= 0),
    CONSTRAINT pk_vente       PRIMARY KEY (id_vente),
    CONSTRAINT fk_vente_cli   FOREIGN KEY (id_client)   REFERENCES client(id_client),
    CONSTRAINT fk_vente_emp   FOREIGN KEY (id_employe)  REFERENCES employe(id_employe)
);

-- TABLE 7 : detail_vente
CREATE TABLE detail_vente (
    id_detail     INT            NOT NULL AUTO_INCREMENT,
    id_vente      INT            NOT NULL,
    id_produit    INT            NOT NULL,
    quantite      INT            NOT NULL CHECK (quantite > 0),
    prix_unitaire DECIMAL(10,2)  NOT NULL CHECK (prix_unitaire > 0),
    CONSTRAINT pk_detail      PRIMARY KEY (id_detail),
    CONSTRAINT fk_det_vente   FOREIGN KEY (id_vente)    REFERENCES vente(id_vente),
    CONSTRAINT fk_det_prod    FOREIGN KEY (id_produit)  REFERENCES produit(id_produit)
);

-- TABLE 8 : approvisionnement
CREATE TABLE approvisionnement (
    id_appro       INT            NOT NULL AUTO_INCREMENT,
    id_fournisseur INT            NOT NULL,
    id_produit     INT            NOT NULL,
    quantite       INT            NOT NULL CHECK (quantite > 0),
    date_appro     DATE           NOT NULL,
    prix_achat     DECIMAL(10,2)  NOT NULL CHECK (prix_achat > 0),
    CONSTRAINT pk_appro      PRIMARY KEY (id_appro),
    CONSTRAINT fk_app_four   FOREIGN KEY (id_fournisseur) REFERENCES fournisseur(id_fournisseur),
    CONSTRAINT fk_app_prod   FOREIGN KEY (id_produit)     REFERENCES produit(id_produit)
);

-- 3. INSERTIONS 


-- Catégories
INSERT INTO categorie (nom_categorie, description) VALUES
('Alimentation',      'Produits alimentaires de base'),
('Boissons',          'Boissons gazeuses, jus et eau'),
('Produits laitiers', 'Lait, fromage, yaourt et beurre'),
('Hygiène',           'Savon, shampoing et soins personnels'),
('Nettoyage',         'Produits dentretien ménager'),
('Boulangerie',       'Pain, gâteaux et viennoiseries'),
('Surgelés',          'Produits congelés et surgelés'),
('Épicerie fine',     'Produits importés et spéciaux');

-- Fournisseurs
INSERT INTO fournisseur (nom, telephone, email, adresse) VALUES
('Distriboisson SARL',   '+509-3456-7890', 'contact@distriboisson.ht',  'Pétion-Ville, Haïti'),
('Haïti Food Import',    '+509-2234-5678', 'info@haitifood.ht',         'Port-au-Prince, Haïti'),
('Tropical Supply Co.',  '+509-3789-1234', 'supply@tropical.ht',        'Delmas 33, Haïti'),
('FrigoMax Haiti',       '+509-2567-8901', 'frigomax@gmail.com',        'Tabarre, Haïti'),
('BoulPain Distribution','+509-3678-4321', 'boulpain@outlook.com',      'Croix-des-Bouquets, Haïti'),
('CleanPro Haiti',       '+509-2890-3456', 'cleanpro@yahoo.com',        'Carrefour, Haïti'),
('LaFerme Laitière',     '+509-3901-2345', 'laferme@laferme.ht',        'Léogâne, Haïti'),
('MegaImport HTI',       '+509-2123-6789', 'mega@megaimport.ht',        'Zone Industrielle, Haïti');

-- Produits
INSERT INTO produit (nom_produit, prix_vente, stock_actuel, id_categorie, id_fournisseur) VALUES
('Riz Blanc 5kg',         350.00, 120, 1, 2),
('Jus dorange 1L',        85.00, 200, 2, 1),
('Lait entier 1L',          95.00, 150, 3, 7),
('Savon Palmolive',         60.00, 300, 4, 6),
('Détergent Ajax 500g',     75.00, 180, 5, 6),
('Pain de mie',             55.00, 100, 6, 5),
('Poulet surgelé 2kg',     450.00,  80, 7, 4),
('Fromage importé 200g',   280.00,  60, 8, 8),
('Pâtes alimentaires 1kg', 110.00, 140, 1, 2),
('Eau minérale 1.5L',       50.00, 400, 2, 1),
('Yaourt nature 500g',      80.00,  90, 3, 7),
('Shampoing Pantene',      145.00, 110, 4, 6);

-- Clients
INSERT INTO client (nom, prenom, telephone, email, adresse, date_inscription) VALUES
('Cherestal',      'Chedly',   '+509-3101-1111', 'jean.marie@gmail.com',   'Bergeaud',   '2025-01-15'),
('Loveson',   'Vilsenat',  '+509-3202-2222', 'Loveson.vilsenat@gmail.com',     'Les Cayes',     '2025-02-20'),
('Philidor',    'Wildor','+509-3303-3333', 'Philidor.Wildor@gmail.com', 'Les Cayes',        '2026-03-05'),
('Joseph',  'Michena',    '+509-3404-4444', 'joseph.michena@gmail.com',    'Carrefour',        '2025-03-18'),
('Baptiste',  'Johnley', '+509-3505-5555', NULL,                     'Tabarre',          '2025-04-01'),
('Toussaint', 'Edna',    '+509-3606-6666', 'edna.t@gmail.com',       'Léogâne',          '2025-04-12'),
('Charles',   'Navensky',  '+509-3707-7777', 'Navensky.charles@gmail.com',     'Jacmel',           '2025-05-03'),
('Ketchelle',    'Wislande','+509-3808-8888', 'wisla@gmail.com',        'Cap-Haïtien',      '2025-05-22');

-- Employés
INSERT INTO employe (nom, prenom, poste, salaire, date_embauche, telephone) VALUES
('Soane',  'Thelusma', 'Caissière',             18000.00, '2023-01-10', '+509-4101-1010'),
('Luline','Jean-Paul', 'Magasinier',            16000.00, '2023-03-15', '+509-4202-2020'),
('Aristide', 'Guerline',  'Responsable Stock',     22000.00, '2022-07-20', '+509-4303-3030'),
('Laguerre', 'Dieudonne', 'Directeur Général',     45000.00, '2021-01-05', '+509-4404-4040'),
('Belizaire','Myrtha',    'Caissière',             18000.00, '2023-06-01', '+509-4505-5050'),
('Casimir',  'Robens',    'Agent de Sécurité',     14000.00, '2024-02-14', '+509-4606-6060'),
('Sainvil',  'Nadine',    'Responsable Marketing', 25000.00, '2022-11-01', '+509-4707-7070'),
('Fleurival','Daphney',   'Comptable',             28000.00, '2021-09-15', '+509-4808-8080');

-- Ventes
INSERT INTO vente (date_vente, id_client, id_employe, montant_total) VALUES
('2026-01-10 09:30:00', 1, 1, 895.00),
('2026-01-12 11:00:00', 2, 1, 540.00),
('2026-01-15 14:15:00', 3, 5, 1200.00),
('2026-01-20 10:45:00', 4, 1, 330.00),
('2026-02-02 08:00:00', 5, 5, 450.00),
('2026-02-14 16:00:00', 6, 1, 650.00),
('2026-02-20 12:30:00', 7, 5, 970.00),
('2026-03-05 15:00:00', 8, 1, 780.00);

-- Details des ventes
INSERT INTO detail_vente (id_vente, id_produit, quantite, prix_unitaire) VALUES
(1, 1,  2, 350.00),
(1, 4,  1,  60.00),
(1, 6,  3,  55.00),
(2, 3,  2,  95.00),
(2, 10, 7,  50.00),
(3, 7,  2, 450.00),
(3, 8,  1, 280.00),
(4, 6,  2,  55.00),
(4, 5,  3,  75.00),
(5, 7,  1, 450.00),
(6, 2,  3,  85.00),
(6, 11, 2,  80.00),
(7, 9,  3, 110.00),
(7, 12, 4, 145.00),
(8, 1,  1, 350.00),
(8, 3,  2,  95.00);

-- Approvisionnements
INSERT INTO approvisionnement (id_fournisseur, id_produit, quantite, date_appro, prix_achat) VALUES
(2, 1,  200, '2025-12-01', 280.00),
(1, 2,  300, '2025-12-05', 65.00),
(7, 3,  150, '2025-12-10', 75.00),
(6, 4,  400, '2025-12-10', 45.00),
(6, 5,  250, '2025-12-15', 55.00),
(5, 6,  120, '2025-12-20', 40.00),
(4, 7,  100, '2026-01-03', 350.00),
(8, 8,   80, '2026-01-05', 200.00);

-- 4. AFFICHAGE DE LA STRUCTURE DE CHAQUE TABLE

DESCRIBE categorie;
DESCRIBE fournisseur;
DESCRIBE produit;
DESCRIBE client;
DESCRIBE employe;
DESCRIBE vente;
DESCRIBE detail_vente;
DESCRIBE approvisionnement;

-- 5. AFFICHAGE DU CONTENU DE CHAQUE TABLE

SELECT * FROM categorie;
SELECT * FROM fournisseur;
SELECT * FROM produit;
SELECT * FROM client;
SELECT * FROM employe;
SELECT * FROM vente;
SELECT * FROM detail_vente;
SELECT * FROM approvisionnement;


-- requete jointure 1 qui  Liste de tous les produits avec leur catégorie et fournisseur
-- Pourquoi ? Pour voir d'un seul coup d'œil quel produit appartient à quelle
-- catégorie et quel fournisseur le livre, sans consulter 3 tables séparément.

SELECT
    p.id_produit,
    p.nom_produit,
    p.prix_vente,
    p.stock_actuel,
    c.nom_categorie,
    f.nom AS fournisseur
FROM produit p
JOIN categorie   c ON p.id_categorie   = c.id_categorie
LEFT JOIN fournisseur f ON p.id_fournisseur = f.id_fournisseur
ORDER BY c.nom_categorie, p.nom_produit;

-- JOINTURE 2 : Détail complet de chaque vente (client, employé, produit, quantité, sous-total)
-- Pourquoi ? Pour produire un reçu ou un rapport de vente complet qui relie
-- le client, l'employé caissier, les produits achetés et les montants.
SELECT
    v.id_vente,
    v.date_vente,
    CONCAT(cl.nom, ' ', cl.prenom)   AS client,
    CONCAT(e.nom, ' ', e.prenom)     AS caissier,
    p.nom_produit,
    dv.quantite,
    dv.prix_unitaire,
    (dv.quantite * dv.prix_unitaire) AS sous_total
FROM vente v
JOIN client      cl ON v.id_client    = cl.id_client
JOIN employe     e  ON v.id_employe   = e.id_employe
JOIN detail_vente dv ON v.id_vente    = dv.id_vente
JOIN produit     p  ON dv.id_produit  = p.id_produit
ORDER BY v.date_vente;

-- JOINTURE 3 : Historique des approvisionnements avec nom du fournisseur et du produit
-- Pourquoi ? Pour suivre quels fournisseurs ont livré quels produits, à quel
-- prix et en quelle quantité, afin de comparer le prix d'achat au prix de vente.
SELECT
    a.id_appro,
    a.date_appro,
    f.nom         AS fournisseur,
    p.nom_produit,
    a.quantite,
    a.prix_achat,
    p.prix_vente,
    (p.prix_vente - a.prix_achat) AS marge_unitaire
FROM approvisionnement a
JOIN fournisseur f ON a.id_fournisseur = f.id_fournisseur
JOIN produit     p ON a.id_produit     = p.id_produit
ORDER BY a.date_appro;

-- JOINTURE 4 (bonus) : Chiffre d'affaires par employé (caissier)
-- Pourquoi ? Pour évaluer la performance de chaque caissier sur les ventes.
SELECT
    CONCAT(e.nom, ' ', e.prenom) AS employe,
    e.poste,
    COUNT(v.id_vente)            AS nb_ventes,
    SUM(v.montant_total)         AS chiffre_affaires
FROM employe e
LEFT JOIN vente v ON e.id_employe = v.id_employe
GROUP BY e.id_employe
ORDER BY chiffre_affaires DESC;

-- ---- MYSQL ----

-- A) Création d'au moins 5 utilisateurs
CREATE USER IF NOT EXISTS 'cherestal_chedly'@'localhost'    IDENTIFIED BY 'ched@2026!';
CREATE USER IF NOT EXISTS 'Philidor_Wildor'@'localhost'   IDENTIFIED BY 'phili@2026!';
CREATE USER IF NOT EXISTS 'comptable_super'@'localhost'IDENTIFIED BY 'Compta@2026!';
CREATE USER IF NOT EXISTS 'caissier_super'@'localhost' IDENTIFIED BY 'Caiss@2026!';
CREATE USER IF NOT EXISTS 'stagiaire_super'@'localhost'IDENTIFIED BY 'Stage@2026!';

-- B) Donner TOUS les droits à 3 utilisateurs
GRANT ALL PRIVILEGES ON supermarche_db.* TO 'cherestal_chedly'@'localhost';
GRANT ALL PRIVILEGES ON supermarche_db.* TO 'Philidor_Wildor'@'localhost';
GRANT ALL PRIVILEGES ON supermarche_db.* TO 'comptable_super'@'localhost';
GRANT ALL PRIVILEGES ON supermarche_db.* TO 'caissier_super'@'localhost';

-- C) Donner droits limités au caissier (SELECT seulement sur vente et detail_vente)
GRANT SELECT ON supermarche_db.vente        TO 'caissier_super'@'localhost';
GRANT SELECT ON supermarche_db.detail_vente TO 'caissier_super'@'localhost';
GRANT SELECT ON supermarche_db.produit      TO 'caissier_super'@'localhost';

-- Empêcher le stagiaire d'accéder aux tables employe et approvisionnement
-- (On lui donne accès à certaines tables SEULEMENT)
GRANT SELECT ON supermarche_db.produit    TO 'stagiaire_super'@'localhost';
GRANT SELECT ON supermarche_db.categorie  TO 'stagiaire_super'@'localhost';
GRANT SELECT ON supermarche_db.client     TO 'stagiaire_super'@'localhost';
-- NE PAS donner accès à employe ni approvisionnement pour le stagiaire

-- D) Modifier le mot de passe de deux utilisateurs
ALTER USER 'caissier_super'@'localhost'  IDENTIFIED BY 'NouveauCaiss@2026!';
ALTER USER 'stagiaire_super'@'localhost' IDENTIFIED BY 'NouveauStage@2026!';


-- Appliquer les changements
FLUSH PRIVILEGES;

-- E) Exporter la base 
-- mysqldump -u root -p supermarche_db > export_db.sql