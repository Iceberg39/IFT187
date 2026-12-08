/*
Objectif
  Relativement au questionnaire Q000001, déterminer les formations antérieures pour lesquelles
tous les répondants ayant cette formation ont répondu à au moins 90 % des questions.
Prédicat
  La formation antérieure "formation" fait que tous les répondants ayant cette formation ont répondu à au moins 90 % des questions.
*/
-- X09
WITH nombreQuestion AS (
    SELECT count(noq) AS nbQuestion
    FROM question
    WHERE idq = 'Q000001'
),
pourcentReponse AS (
    SELECT matricule, cast(count(noq) AS float)/nbQuestion*100 AS pourcentage
    FROM reponse, nombreQuestion
    WHERE idq = 'Q000001'
    GROUP BY matricule, nbQuestion
)
SELECT description AS formation
FROM pourcentReponse
JOIN rcm USING (matricule)
JOIN choixqcm USING (idq, noq, nochoix)
WHERE idq = 'Q000001' AND pourcentage >= 90 AND noq = 1
GROUP BY formation