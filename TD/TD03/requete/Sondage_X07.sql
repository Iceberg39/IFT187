/*
Objectif
  Déterminer, pour chaque questionnaire, les formulaires dont le taux de réponse est supérieur à
la moyenne des taux de réponse des questionnaires dont la période de saisie est terminée.
Prédicat
  Le formulaire du questionnaire "idq" répondu par l'étudiant "matricule" à un taux de réponse supérieur à la moyenne.
Présentation
  Trier en ordre de questionnaire puis de taux de réponse.
*/
-- X07

WITH tauxFormulaireFini AS (
    SELECT idq, count(noq) as tauxReponse
    FROM formulaire
    JOIN questionnaire USING (idq)
    JOIN reponse USING (idq, matricule)
    WHERE datefin < CURRENT_DATE
    GROUP BY idq
),
nbDeFormulaire AS (
    SELECT idq, count(matricule) AS nbFormulaire
    FROM formulaire
    GROUP BY idq
),
tauxParFormulaire AS (
    SELECT idq, matricule, count(noq) AS nbReponse
    FROM formulaire
    LEFT JOIN reponse USING (matricule, idq)
    GROUP BY matricule, idq
),
tauxFormulaire2 AS (
    SELECT idq, sum(tauxReponse)/nbFormulaire AS tauxReponse
    FROM tauxFormulaireFini
    JOIN nbDeFormulaire USING (idq)
    GROUP BY idq, nbFormulaire
)
SELECT idq, matricule
FROM tauxParFormulaire
JOIN tauxFormulaire2 USING (idq)
WHERE nbReponse > tauxReponse
ORDER BY idq, matricule;