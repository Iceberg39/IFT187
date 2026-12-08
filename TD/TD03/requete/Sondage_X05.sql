/*
Objectif
  Trouver les répondants qui ont répondu à toutes les questions des questionnaires auxquels ils ont répondu.
Prédicat
  Le répondant ayant le matricule "matricule" nommé "prénom" "nom" a répondu à toutes les questions
Présentation
  Trier en ordre de matricule.
Clarification
  Ne pas considérer les répondants n’ayant répondu à aucun questionnaire.
*/
-- X05
WITH repondantCompletQ1 AS (
    SELECT matricule, CASE
        WHEN count(noq) = 9 OR count(noq) = 0 THEN TRUE
        ELSE FALSE
        END AS reponduTout
    FROM reponse
    WHERE idq = 'Q000001'
    GROUP BY matricule, idq
),
repondantCompletQ2 AS (
    SELECT matricule, CASE
        WHEN count(noq) = 2 AND idq = 'Q000002' OR count(noq) = 0 AND idq = 'Q000002' THEN TRUE
        ELSE FALSE
        END AS reponduTout
    FROM reponse
    WHERE idq = 'Q000002'
    GROUP BY matricule, idq
)
SELECT matricule, prenom, nom
FROM repondant
JOIN repondantCompletQ1 USING (matricule)
JOIN repondantCompletQ2 USING (matricule)
WHERE repondantCompletQ1.reponduTout = TRUE OR repondantCompletQ2.reponduTout = TRUE
ORDER BY matricule;