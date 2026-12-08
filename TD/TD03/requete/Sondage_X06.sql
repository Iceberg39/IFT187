/*
Objectif
  Déterminer les répondants ayant répondu à au moins un questionnaire et qui n’ont répondu
à aucune question à choix multiple ouvert par le choix ouvert.
Prédicat
  L'étudiant "matricule" du nom de "prénom" "nom" a répondu à au moins un questionnaire et qui n’a pas répondu
à aucune question à choix multiple ouvert par le choix ouvert.
Présentation
  Trier en ordre de nom, prénom et matricule.
*/
-- X06
WITH repondantOuvert AS (
    SELECT matricule, TRUE AS reponseOuverte
    FROM ro
    JOIN question USING (idq, noq)
    WHERE typeq = 'QCMO'
)
SELECT matricule, prenom, nom
FROM repondant
LEFT JOIN repondantOuvert USING (matricule)
WHERE reponseOuverte IS NULL;