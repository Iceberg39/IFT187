SET SCHEMA 'Centaures';

CREATE OR REPLACE PROCEDURE livrer(arg_produit SMALLINT, arg_commande SMALLINT)
LANGUAGE sql AS
    $$
    WITH livrable AS (
        SELECT CASE
            WHEN restant_livrer(arg_produit, arg_commande) = 0 THEN FALSE
            ELSE TRUE
            END AS livrable
    ),
    client AS (
        SELECT idClient, idcommande
        FROM client
        JOIN commande USING (idclient)
        WHERE idcommande = arg_commande
    ),
    livraison_utilise AS (
        SELECT idLivraison, livraison.idcommande
        FROM livraison, client
        JOIN commande USING (idcommande)
        WHERE commande.idcommande = client.idclient
        ORDER BY idlivraison DESC
        LIMIT 1
    )
    INSERT INTO contenu_livraison (idlivraison, idproduit, idcommande)
    SELECT idlivraison, arg_produit, idcommande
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