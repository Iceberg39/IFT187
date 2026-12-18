SET SCHEMA 'Centaures';

CREATE OR REPLACE PROCEDURE livrer(arg_produit SMALLINT, arg_commande SMALLINT)
LANGUAGE sql AS
    $$
    WITH nombre_livre AS (
        SELECT count(idlivraison) AS nombre_livraison
        FROM livraison
        JOIN contenu_livraison USING (idlivraison)
        WHERE idcommande = arg_commande AND idproduit = arg_commande
    ),
    nombre_commande AS (
        SELECT count(numéroitem) AS nombre_commande
        FROM contenu_commande
        WHERE idcommande = arg_commande AND idproduit = arg_produit
    ),
    livrable AS (
        SELECT CASE
            WHEN nombre_commande.nombre_commande - nombre_livre.nombre_livraison = 0 THEN FALSE
            ELSE TRUE
            END AS livrable
        FROM nombre_commande, nombre_livre
    ),
    client AS (
        SELECT idClient, idcommande
        FROM client
        JOIN commande USING (idclient)
        WHERE idcommande = arg_commande
    ),
    livraison_utilise AS (
        SELECT idLivraison
        FROM livraison, client
        JOIN commande USING (idcommande)
        WHERE commande.idcommande = client.idclient
        ORDER BY idlivraison DESC
        LIMIT 1
    )
    INSERT INTO contenu_livraison (idlivraison, idproduit)
    SELECT idlivraison, arg_produit
    FROM livraison_utilise, livrable
    WHERE livrable.livrable = TRUE
    $$;

CREATE OR REPLACE PROCEDURE evaluer(arg_client SMALLINT, arg_produit SMALLINT, arg_evaluation eval)
LANGUAGE sql AS
    $$
        INSERT INTO evaluation
        SELECT arg_client, arg_produit, arg_evaluation
        WHERE NOT EXISTS(
            SELECT idclient
            FROM evaluation
            WHERE idClient = arg_client AND idProduit = arg_produit
        )
    $$;