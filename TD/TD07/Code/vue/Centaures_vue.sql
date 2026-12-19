SET SCHEMA 'Centaures';

CREATE VIEW achat AS
    SELECT client.prénom, produit.nom, count(produit.idproduit) AS quantité, evaluation
    FROM contenu_commande
    JOIN commande USING (idcommande)
    JOIN client USING (idclient)
    JOIN produit USING (idproduit)
    JOIN evaluation USING (idclient, idproduit)
    GROUP BY client.prénom, produit.nom, evaluation;

CREATE VIEW detail_livraison AS
    SELECT idlivraison, client.prénom, transporteur.nom AS transporteur_nom, produit.nom AS Produit_nom, count(numéroitem)
    FROM livraison
    JOIN commande USING (idcommande)
    JOIN contenu_livraison USING (idlivraison)
    JOIN client USING (idclient)
    JOIN transporteur USING (idtransporteur)
    JOIN produit USING (idproduit)
    GROUP BY idlivraison, client.prénom, produit.nom, transporteur.nom;
