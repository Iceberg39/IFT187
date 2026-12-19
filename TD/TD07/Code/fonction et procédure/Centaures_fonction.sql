SET SCHEMA 'Centaures';

CREATE OR REPLACE FUNCTION restant_livrer(arg_produit SMALLINT, arg_commande SMALLINT)
RETURNS SMALLINT
LANGUAGE sql AS
    $$
    WITH nombre_livre AS (
        SELECT count(idlivraison) AS nombre_livraison
        FROM contenu_livraison
        WHERE idcommande = arg_commande AND idproduit = arg_commande
    ),
     nombre_commande AS (
         SELECT count(numéroitem) AS nombre_commande
         FROM contenu_commande
         WHERE idcommande = arg_commande AND idproduit = arg_produit
     )
    SELECT nombre_commande.nombre_commande - nombre_livraison
    FROM nombre_livre, nombre_commande
    $$;

CREATE OR REPLACE FUNCTION trigger_depasse_pas()
    RETURNS TRIGGER
    LANGUAGE plpgsql AS
    $$
    declare
        ligne record;
        iter smallint := 0;
    begin
        for ligne in
            SELECT idproduit, idcommande
            FROM new
        loop
            if not restant_livrer(ligne.idproduit, ligne.idcommande) < 0 then
                iter := 1 + iter;
            end if;
            end loop;

        if iter = count(new.idProduit) then
            return new;
        end if;
    end;
    $$;

CREATE OR REPLACE TRIGGER depasse_pas
    AFTER INSERT ON contenu_livraison
    EXECUTE FUNCTION trigger_depasse_pas();


CREATE OR REPLACE FUNCTION trigger_meme_client_livraison()
    RETURNS TRIGGER
    LANGUAGE plpgsql AS
    $$
    declare
        ligne_livraison record;
        ligne_commande record;
        iter_livraison smallint := 0;
        iter_commande smallint := 0;
        premier_client smallint := -1;
        nombre_commande_bonne SMALLINT;
    begin
        for ligne_livraison in
            SELECT idlivraison
            FROM new
            loop
                premier_client := -1;
                SELECT count(idcommande) AS nombre
                INTO nombre_commande_bonne
                FROM new
                WHERE idLivraison = ligne_livraison;
                for ligne_commande in
                    SELECT idcommande
                    FROM new
                    WHERE idlivraison = ligne_livraison
                loop
                    if premier_client = -1 then
                        SELECT idclient
                        INTO premier_client
                        FROM commande
                        WHERE idcommande = ligne_commande;
                    else
                        if exists(
                            SELECT idclient
                            FROM commande
                            WHERE idclient = premier_client AND idcommande = ligne_commande
                        ) then
                            iter_commande := iter_commande + 1;
                        end if;
                    end if;
                end loop;
                if iter_commande = nombre_commande_bonne then
                    iter_livraison := iter_livraison + 1;
                end if;
            end loop;

        if iter_livraison = count(new.idLivraison) then
            return new;
        end if;
    end;
    $$;