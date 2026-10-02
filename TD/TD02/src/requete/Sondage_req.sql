/*
============================================================================== A
Produit : CoFELI:Exemple/Sondage
Trimestre : 2026-3
Composant : Sondage_req.sql (ébauche)
Encodage : UTF-8, sans BOM; fin de ligne Unix (LF)
Plateforme : PostgreSQL 9.4 à 16.2
Responsables : ameni.souid@usherbrooke.ca ; christina.khnaisser@usherbrooke.ca ; luc.lavoie@usherbrooke.ca
Version : 0.1.1a
Statut : travail en cours
============================================================================== A
*/

/*
==============================================================================
R01
Quelles sont les questions ouvertes ?
Donner le numéro du questionnaire, le numéro de question et le libellé.
==============================================================================
*/
SELECT idQ, noQ, libelle
FROM Question
WHERE typeQ = 'QO'
;

/*
==============================================================================
R02
Quelles sont les questions à choix multiples du questionnaire Q000001 ?
Donner le numéro de question et le libellé.
==============================================================================
*/
SELECT noq, libelle
FROM question
WHERE idq = 'Q000001' and typeq = 'QCM';

/*
==============================================================================
R03
Combien y a-t-il de questions dans le questionnaire Q000001 ?
Donner le nombre.
==============================================================================
*/
SELECT typeq
FROM Question
WHERE idQ = 'Q000001';

/*
==============================================================================
R04.
Combien y a-t-il eu de questionnaires saisissables entre le 18 et le 23 aout 2015 ?
Donner le nombre.
==============================================================================
*/
SELECT count(*)
FROM questionnaire
WHERE datedebut >= DATE('2015-08-18') AND datedebut <= DATE('2015-08-23');

/*
==============================================================================
R05.
Quel est l’inventaire des réponses à la question 6 du questionnaire Q000001 ?
Donner la matricule du répondant et le texte des réponses.
==============================================================================
*/
SELECT matricule, description
FROM rcm
INNER JOIN choixqcm USING (idq, noq, nochoix)
WHERE idq = 'Q000001' AND noq = 6;

/*
==============================================================================
R06.
Quel est l’inventaire des réponses à la question 8 du questionnaire Q000001 différentes de « Non » ?
Donner la matricule du répondant et le texte des réponses.
==============================================================================
*/
SELECT matricule, description
FROM rcm
INNER JOIN choixqcm USING (idq, noq, nochoix)
WHERE idq = 'Q000001' AND noq = 8 AND description != 'Non';

/*
==============================================================================
R07.
Quels sont les répondants dont les formulaires ont été saisis à une date postérieure
à la date limite du questionnaire correspondant ?
Donner la matricule, la date de saisie, le numéro du questionnaire et la date
limite prescrite par le questionnaire.
==============================================================================
*/
SELECT matricule, datereponse, idq, datefin
FROM formulaire
INNER JOIN questionnaire USING (idq)
WHERE datefin < datereponse;

/*
==============================================================================
R08.
Quels sont les répondants qui ont répondu aux deux questionnaires Q000001 et Q000002 ?
Donner le nom, le prénom et le matricule.
==============================================================================
*/
WITH etuQ12 AS (
    SELECT matricule
    FROM formulaire
    WHERE idq = 'Q000001'
    INTERSECT
    SELECT matricule
    FROM formulaire
    WHERE idq = 'Q000002')
SELECT nom, prenom, matricule
FROM etuQ12
INNER JOIN repondant USING (matricule);

/*
==============================================================================
R09.
Quels sont les répondants qui sont des homonymes (même nom et même prénom) ?
Donner le nom, le prénom ainsi que le matricule et le courriel de chacun.
==============================================================================
*/
SELECT r1.nom, r1.prenom, r1.matricule, r1.courriel
FROM repondant AS r1, repondant AS r2
WHERE r1.nom = r2.nom AND r1.prenom = r2.prenom AND r1.matricule != r2.matricule;

/*
==============================================================================
R10.
Sur la base des réponses au questionnaire Q000001, calculer le ratio de répondants
du groupe 01 par rapport à ceux du groupe 02 ?
==============================================================================
*/
WITH groupe1 AS (
    SELECT matricule
    FROM rcm
    INNER JOIN choixqcm USING (idq, noq, nochoix)
    WHERE idq = 'Q000001' AND description = '1'
    ),
groupe2 AS (
    SELECT matricule
    FROM rcm
    INNER JOIN choixqcm USING (idq, noq, nochoix)
    WHERE idq = 'Q000001' AND description = '2'
    )
SELECT CASE WHEN count(groupe2) = 0
    THEN NULL
    ELSE count(groupe1)/count(groupe2)
    END
FROM groupe1, groupe2;

/*
==============================================================================
R11.
Quel est le pourcentage des répondants ayant une formation antérieure en informatique
et qui ont répondu « Oui » à la question « Q3 — Connaissez-vous le langage SQL ? »
du questionnaire Q000001 ? Donner le nom, le prénom, et la formation antérieure du répondant.
==============================================================================
*/
WITH gensInformatique AS (
    SELECT matricule, description
    FROM rcm
    INNER JOIN choixqcm USING (idq, noq, nochoix)
    WHERE noq = 6 AND description IN ('DEC en technique en informatique', 'DEC en science informatique et mathématiques')
    INTERSECT
    SELECT matricule, description
    FROM rcm
    INNER JOIN choixqcm USING (idq, noq, nochoix)
    INNER JOIN question USING (idq, noq)
    WHERE idq = 'Q000001' AND description = 'Oui' AND libelle = 'Q3 - Connaissez-vous le langage SQL?'
    ),
pourcentage AS (
    SELECT count(gensInformatique.matricule)/count(repondant.matricule)*100 AS Pourcentage, repondant.matricule
    FROM repondant, gensInformatique
    GROUP BY repondant.matricule

)
SELECT nom, prenom, description
FROM gensInformatique, pourcentage
INNER JOIN repondant USING (matricule);

/*
==============================================================================
R12.
Quelle est la période durant laquelle il y a eu le plus grand nombre de répondants :
entre le 15 et le 20 aout 2015 ou entre le 20 et 28 aout 2015 ?
==============================================================================
*/
WITH repondant1520 AS (
    SELECT matricule
    FROM formulaire
    WHERE datereponse > DATE('2015-08-15') AND datereponse < DATE('2015-08-20')
    ),
    repondant2028 AS (
        SELECT matricule
        FROM formulaire
        WHERE datereponse > DATE('2015-08-20') AND datereponse < DATE('2015-08-28')
    )
SELECT CASE WHEN count(repondant2028.matricule) < count(repondant1520.matricule)
THEN 'plus grand nombre de répondants entre le 15 et le 20 aout 2015'
ELSE 'plus grand nombre de répondants entre le 20 et 28 aout 2015'
END AS plusDeRépondant
FROM repondant1520, repondant2028;

/*
==============================================================================
R13.
En prenant en compte le barème suivant pour les questions 1 et 2 du questionnaire Q000002,
Dresser la liste des répondants avec le résultat obtenu (le résultat est la somme des notes obtenues aux questions 1 et 2).
Ajouter la mention « Réussi » si le résultat est au moins 10 et « Échec » sinon.
Donner le nom, le prénom, le matricule, le résultat et la mention.

Barème
Question  Choix   Note
1         1	      -5
1	        2	       0
1	        3	       5
1	        4	      10
2	        1	       0
2	        2	      10
2	        3	       5
2	        4	       0
==============================================================================
*/
WITH listeNotesQ1 AS (
    SELECT matricule, CASE
        WHEN nochoix = 1
        THEN -5
        WHEN nochoix = 2
        THEN 0
        WHEN nochoix = 3
        THEN 5
        WHEN nochoix = 4
        THEN 10
        END AS resultat
    FROM rcm
    WHERE idq = 'Q000002' AND noq = 1
),
listeNoteQ2 AS (
    SELECT matricule, CASE
            WHEN nochoix = 1
             THEN 0
            WHEN nochoix = 2
             THEN 10
            WHEN nochoix = 3
             THEN 5
            WHEN nochoix = 4
             THEN 0
        END AS resultat
    FROM rcm
    WHERE idq = 'Q000002' AND noq = 2
    ),
resultatEtudiant AS (
    SELECT listeNotesQ1.matricule, SUM(listeNotesQ1.resultat)+SUM(listeNoteQ2.resultat) AS Resultat, CASE
        WHEN SUM(listeNotesQ1.resultat)+SUM(listeNoteQ2.resultat) > 9
        THEN 'Réussi'
        ELSE 'Échec'
        END AS Mention
    FROM listeNotesQ1, listeNoteQ2
    GROUP BY listeNotesQ1.matricule
)
SELECT nom, prenom, resultatEtudiant.matricule, resultatEtudiant.Resultat, CASE
    WHEN resultatEtudiant.Resultat > 9
    THEN 'Réussi'
    ELSE 'Échec'
    END AS Mention
FROM resultatEtudiant
INNER JOIN repondant USING (matricule);
/*
============================================================================== Z
.Contributeurs :
  (BG) Bernadette.Guérard@USherbrooke.ca
  (AF) Anatole.France@USherbrooke.ca

.Adresse, droits d’auteur et copyright :
  Département d’informatique
  Faculté des sciences
  Université de Sherbrooke
  Sherbrooke (Québec)  J1K 2R1
  Canada

  [CC-BY-NC-4.0 (http://creativecommons.org/licenses/by-nc/4.0)]

.Tâches projetées :
  S.O.

.Tâches réalisées :
  * 2024-04-04 (LL01) : Restructuration pour intégration à CoFELI
    - Changement de noms, élimination des fichiers doublons
  * 2022-01-10 (LL01) : Diverses corrections de coquilles
    - Uniformisation des commentaires
  * 2015-08-20 (SF) : Création initiale

.Références :
  * [epp] CoFELI:Exemples/Sondage/Sondage_DDV.pdf
  * [std] Akademia:Modules/BD190-STD-SQL-01_NDC.pdf

--------------------------------------------------------------------------------
-- fin de Exemples/Sondage/Sondage_req.sql
============================================================================== Z
*/
