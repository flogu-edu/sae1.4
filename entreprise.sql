DROP DATABASE IF EXISTS entreprise;
CREATE DATABASE entreprise;
USE entreprise;

CREATE TABLE packaging (
    id_packaging INT PRIMARY KEY AUTO_INCREMENT,
    lebelle_packaging VARCHAR(255)
);

CREATE TABLE categorie (
    id_categorie INT PRIMARY KEY AUTO_INCREMENT,
    libelle_categorie VARCHAR(255)
);

CREATE TABLE regle_reappro (
    id_regle INT PRIMARY KEY AUTO_INCREMENT,
    seuil_declenchement INT,
    stock_maximum INT
);

CREATE TABLE ligne_prod (
    id_ligne INT PRIMARY KEY AUTO_INCREMENT,
    nom_ligne VARCHAR(255),
    capacite_min INT,
    capacite_t_an DECIMAL
);

CREATE TABLE partenaire (
    id_partenaire INT PRIMARY KEY AUTO_INCREMENT,
    raison_sociale VARCHAR(255),
    role_tiers VARCHAR(255),
    contact VARCHAR(255),
    email VARCHAR(255),
    tel VARCHAR(255),
    adresse VARCHAR(255),
    cp VARCHAR(255),
    ville VARCHAR(255),
    pays VARCHAR(255),
    classe_age VARCHAR(255)
);

CREATE TABLE action_co (
    id_action INT PRIMARY KEY AUTO_INCREMENT,
    nom_action VARCHAR(255),
    type_action VARCHAR(255),
    date_debut DATE,
    date_fin DATE,
    budget DECIMAL
);

CREATE TABLE produit (
    id_produit INT PRIMARY KEY AUTO_INCREMENT,
    nom_produit VARCHAR(255),
    nature_produit VARCHAR(255),
    poids_g INT,
    longueur_mm INT,
    inclusions VARCHAR(255),
    fourrage VARCHAR(255),
    prix_vente_ht DECIMAL,
    stock_actuel INT,

    id_categorie INT,
    id_regle INT,

    FOREIGN KEY (id_categorie) REFERENCES categorie(id_categorie),
    FOREIGN KEY (id_regle) REFERENCES regle_reappro(id_regle)
);

CREATE TABLE commande_client (
    id_cmd_cli INT PRIMARY KEY AUTO_INCREMENT,
    date_cmd DATE,
    date_liv_prevue DATE,
    date_liv_reelle DATE,
    note_satisfaction INT,
    commentaire TEXT,
    status VARCHAR(255),

    id_partenaire INT,
    FOREIGN KEY (id_partenaire) REFERENCES partenaire(id_partenaire)
);

CREATE TABLE commande_fourn (
    id_cmd_fourn INT PRIMARY KEY AUTO_INCREMENT,
    date_cmd DATE,
    date_liv_prevue DATE,
    date_liv_reelle DATE,
    status VARCHAR(255),

    id_partenaire INT,
    FOREIGN KEY (id_partenaire) REFERENCES partenaire(id_partenaire)
);

CREATE TABLE cibler (
    PRIMARY KEY (id_action, id_partenaire),

    id_action INT,
    id_partenaire INT,

    FOREIGN KEY (id_action) REFERENCES action_co(id_action),
    FOREIGN KEY (id_partenaire) REFERENCES partenaire(id_partenaire)
);

CREATE TABLE conditionner (
    PRIMARY KEY (id_produit, id_packaging),

    id_produit INT,
    id_packaging INT,

    FOREIGN KEY (id_produit) REFERENCES produit(id_produit),
    FOREIGN KEY (id_packaging) REFERENCES packaging(id_packaging)
);

CREATE TABLE fabriquer (
    PRIMARY KEY (id_produit, id_ligne),

    id_produit INT,
    id_ligne INT,

    FOREIGN KEY (id_produit) REFERENCES produit(id_produit),
    FOREIGN KEY (id_ligne) REFERENCES ligne_prod(id_ligne)
);

CREATE TABLE proposer (
    prix_achat_ht DECIMAL,
    delai_livraison_j INT,

    PRIMARY KEY (id_produit, id_partenaire),

    id_produit INT,
    id_partenaire INT,

    FOREIGN KEY (id_produit) REFERENCES produit(id_produit),
    FOREIGN KEY (id_partenaire) REFERENCES partenaire(id_partenaire)
);

CREATE TABLE commander_cli (
    qte INT,
    pu_ht DECIMAL,

    PRIMARY KEY (id_produit, id_cmd_cli),

    id_produit INT,
    id_cmd_cli INT,

    FOREIGN KEY (id_produit) REFERENCES produit(id_produit),
    FOREIGN KEY (id_cmd_cli) REFERENCES commande_client(id_cmd_cli)
);

CREATE TABLE contenir_fourn (
    qte INT,
    pu_achat_ht DECIMAL,

    PRIMARY KEY (id_produit, id_cmd_fourn),

    id_produit INT,
    id_cmd_fourn INT,

    FOREIGN KEY (id_produit) REFERENCES produit(id_produit),
    FOREIGN KEY (id_cmd_fourn) REFERENCES commande_fourn(id_cmd_fourn)
);

CREATE TABLE promouvoir (
    PRIMARY KEY (id_produit, id_action),

    id_produit INT,
    id_action INT,

    FOREIGN KEY (id_produit) REFERENCES produit(id_produit),
    FOREIGN KEY (id_action) REFERENCES action_co(id_action)
);

