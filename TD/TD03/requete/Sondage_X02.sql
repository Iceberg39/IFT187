/*
Objectif
  Calculer la répartition des réponses par question en ne considérant que les questions à choix multiples.
Prédicat
  Dans le questionnaire "idQ", la question à choix multiple "noQ" du nom de "libellé" possède une réponse "noChoix"
  décrite par "description" qui a été sélectionné "nbRép" fois.
Présentation
  Trier en ordre de questionnaire, de question et de choix.
Clarification
  Ne pas inclure les couples question-réponse lorsque le nombre de répondants est nul.
*/
-- X02
WITH nbRép AS (
    SELECT idq, noQ, nochoix, count(nochoix) AS nbRep
    FROM rcm
    GROUP BY nochoix, noq, idq
)
SELECT idq, noq, libelle, nochoix, description, nbRep
FROM choixqcm
JOIN nbRép USING (noq, nochoix, idq)
JOIN question USING (idq, noQ)
ORDER BY idq, noq, nochoix;