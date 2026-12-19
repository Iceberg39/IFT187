SET SCHEMA 'Centaures';

CREATE DOMAIN Courriel
    VARCHAR(512)
    CONSTRAINT Courriel_inv
        CHECK (
            VALUE SIMILAR TO '[A-Za-z0-9]+(\.[A-Za-z0-9]+)*@[A-Za-z0-9]+(\.[A-Za-z0-9]+)*'
            );

CREATE DOMAIN Localisation
    VARCHAR(512)
    CONSTRAINT Adresse_Inv
                /*Format adresse: numéro nom-de-rue, Ville, Code postal */
        CHECK (
            VALUE SIMILAR TO '[0-9]+ [A-Za-z]+, [A-Za-z]+, [A-Z][0-9][A-Z] [0-9][A-Z][0-9]'
            );

CREATE DOMAIN Prix
    NUMERIC(10, 2)
    CONSTRAINT Prix_Inv
        CHECK ( VALUE >= 0 );

CREATE DOMAIN URL
    VARCHAR(256)
    CONSTRAINT URL_Inv
        CHECK (
            VALUE SIMILAR TO 'www.centaures.com/produit/[A-Za-z0-9]+'
            );

CREATE DOMAIN Volume
    SMALLINT
    CONSTRAINT Volume_Inv
        CHECK ( VALUE > 0 );

CREATE DOMAIN Poid
    SMALLINT
    CONSTRAINT Poid_Inv
        CHECK ( VALUE > 0 );

CREATE DOMAIN TypeAdresse
    VARCHAR(10)
    CONSTRAINT Type_Inv
        CHECK (
            VALUE = 'Principale' OR VALUE = 'Secondaire' OR VALUE = 'Travail'
            );

CREATE DOMAIN Nom
    VARCHAR(64)
    CONSTRAINT Nom_Inv
        CHECK ( VALUE != '' );

CREATE DOMAIN Telephone
    CHAR(10)
    CONSTRAINT Telephone_Inv
        CHECK (
            VALUE SIMILAR TO '[0-9]{10}'
            );

CREATE DOMAIN Eval
    NUMERIC(1, 0)
    CONSTRAINT Eval_Inv
        CHECK ( VALUE < 6 AND VALUE >= 0);

CREATE TABLE Client
    (
        idClient SMALLINT GENERATED ALWAYS AS IDENTITY,
        prénom Nom NOT NULL,
        nom Nom NOT NULL,
        téléphone Telephone NOT NULL,
        courriel Courriel NOT NULL,
        CONSTRAINT Client_key PRIMARY KEY (idclient)
    );

CREATE TABLE Adresse
    (
        Type_adresse TypeAdresse NOT NULL,
        idClient SMALLINT NOT NULL,
        adresse Localisation NOT NULL,
        CONSTRAINT Adresse_key PRIMARY KEY (Type_adresse, idclient),
        CONSTRAINT Adresse_foreign FOREIGN KEY (idclient) REFERENCES Client (idclient)
);

CREATE TABLE Commande
    (
        idCommande SMALLINT GENERATED ALWAYS AS IDENTITY,
        idClient SMALLINT NOT NULL,
        prix Prix NOT NULL,
        CONSTRAINT Commande_key PRIMARY KEY (idCommande),
        CONSTRAINT Commande_Foreign FOREIGN KEY (idClient) REFERENCES Client (idClient)
);

CREATE TABLE Paiment
    (
        idCommande SMALLINT NOT NULL,
        numéro SMALLINT GENERATED ALWAYS AS IDENTITY,
        montant Prix NOT NULL,
        CONSTRAINT Paiment_key PRIMARY KEY (idCommande, numéro),
        CONSTRAINT Paiment_foreign FOREIGN KEY (idCommande) REFERENCES Commande (idCommande)
);

CREATE TABLE Transporteur
    (
        idTransporteur SMALLINT GENERATED ALWAYS AS IDENTITY,
        nom Nom NOT NULL,
        courriel Courriel NOT NULL,
        localisation Localisation NOT NULL,
        volume Volume NOT NULL,
        CONSTRAINT Transporteur_key PRIMARY KEY (idTransporteur)
);

CREATE TABLE Produit
(
    idProduit SMALLINT GENERATED ALWAYS AS IDENTITY,
    nom Nom NOT NULL,
    prix Prix NOT NULL,
    CONSTRAINT Produit_key PRIMARY KEY (idProduit)
);

CREATE TABLE Livraison
    (
        idLivraison SMALLINT GENERATED ALWAYS AS IDENTITY,
        idCommande SMALLINT NOT NULL,
        idTransporteur SMALLINT NOT NULL,
        adresse Localisation NOT NULL,
        date DATE NOT NULL,
        CONSTRAINT Livraison_key PRIMARY KEY (idLivraison),
        CONSTRAINT Livraison_foreign0 FOREIGN KEY (idCommande) REFERENCES Commande (idCommande),
        CONSTRAINT Livraison_foreign1 FOREIGN KEY (idTransporteur) REFERENCES Transporteur (idTransporteur)
);

CREATE TABLE Contenu_livraison
    (
        idLivraison SMALLINT NOT NULL,
        numéroItem SMALLINT GENERATED ALWAYS AS IDENTITY,
        idProduit SMALLINT NOT NULL,
        idCommande SMALLINT NOT NULL,
        CONSTRAINT Contenu_livraison_key PRIMARY KEY (idLivraison, numéroItem),
        CONSTRAINT Contenu_livraison_foreign0 FOREIGN KEY (idLivraison) REFERENCES Livraison (idLivraison),
        CONSTRAINT Contenu_livraison_foreign1 FOREIGN KEY (idProduit) REFERENCES Produit (idProduit),
        CONSTRAINT Contenu_livraison_foreign2 FOREIGN KEY (idCommande) REFERENCES Commande (idcommande)
);

CREATE TABLE Entrepôt
    (
        idEntrepot SMALLINT GENERATED ALWAYS AS IDENTITY,
        adresse Localisation NOT NULL,
        CONSTRAINT Entrepôt_key PRIMARY KEY (idEntrepot)
);

CREATE TABLE Contenu_Entrepôt
    (
        idProduit SMALLINT NOT NULL,
        idEntrepot SMALLINT NOT NULL,
        quantité SMALLINT NOT NULL,
        seuilMinimal SMALLINT NOT NULL,
        CONSTRAINT Contenu_key PRIMARY KEY (idProduit, idEntrepot),
        CONSTRAINT Contenu_foreign0 FOREIGN KEY (idProduit) REFERENCES Produit (idProduit),
        CONSTRAINT Contenu_foreign1 FOREIGN KEY (idEntrepot) REFERENCES Entrepôt (idEntrepot)
);

CREATE TABLE Produit_Physique
    (
        idProduit SMALLINT NOT NULL,
        volume Volume NOT NULL,
        poid Poid NOT NULL,
        CONSTRAINT Physique_key PRIMARY KEY (idProduit),
        CONSTRAINT Physique_foreign FOREIGN KEY (idProduit) REFERENCES Produit (idProduit)
);

CREATE TABLE Produit_Virtuel
(
    idProduit SMALLINT NOT NULL,
    url URL NOT NULL,
    CONSTRAINT Virtuel_key PRIMARY KEY (idProduit),
    CONSTRAINT Virtuel_foreign FOREIGN KEY (idProduit) REFERENCES Produit (idProduit)
);

CREATE TABLE Contenu_Commande
    (
        idCommande SMALLINT NOT NULL,
        numéroItem SMALLINT GENERATED ALWAYS AS IDENTITY,
        idProduit SMALLINT NOT NULL,
        CONSTRAINT Contenu_Commande_key PRIMARY KEY (idCommande, numéroItem),
        CONSTRAINT Contenu_Comande_foreign0 FOREIGN KEY (idCommande) REFERENCES Commande (idCommande),
        CONSTRAINT Contenu_Commande_foreign1 FOREIGN KEY (idProduit) REFERENCES Produit (idProduit)
);

CREATE TABLE Evaluation
    (
        idClient SMALLINT NOT NULL,
        idProduit SMALLINT NOT NULL,
        evaluation Eval NOT NULL,
        CONSTRAINT Evaluation_key PRIMARY KEY (idClient, idProduit),
        CONSTRAINT Evaluation_foreign0 FOREIGN KEY (idClient) REFERENCES Client (idclient),
        CONSTRAINT Evaluation_foreign1 FOREIGN KEY (idProduit) REFERENCES Produit (idproduit)
);