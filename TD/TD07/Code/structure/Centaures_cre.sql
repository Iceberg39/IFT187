SET SCHEMA 'Centaures';

CREATE DOMAIN Courriel
    VARCHAR(512)
    CONSTRAINT Courriel_inv
        CHECK (
            VALUE SIMILAR TO '[A-Za-z0-9]+(\.[A-Za-z0-9]+)*@[A-Za-z0-9]+(\.[A-Za-z0-9]+)*'
            );

CREATE DOMAIN Adresse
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