/*
Objectif
   Calculer la répartition des réponses par question.
Prédicat
  Dans le questionnaire "idQ", la question "noQ" du nom de "libellé" possède une réponse "noChoix"
  décrite par "description" qui a été sélectionné "nbRép" fois.
Présentation
  Trier en ordre de questionnaire, de question et de choix.
Clarification
  Ne pas inclure les couples question-réponse lorsque le nombre de répondants est nul.
*/
-- X03
WITH nbRép_rcm AS (
    SELECT idq, noQ, nochoix, count(nochoix) AS nbRep_rcm
    FROM rcm
    GROUP BY nochoix, noq, idq
),
nbRép_ro AS (
    SELECT idq, noq, textereponse, count(textereponse) AS nbRep_ro
    FROM ro
    GROUP BY textereponse, noq, idq
)
SELECT idq, noq, libelle, choixqcm.nochoix, description, nbRep_rcm, nbRep_ro
FROM reponse
LEFT JOIN question USING (idq, noQ)
LEFT JOIN choixqcm USING (idq, noq)
LEFT JOIN nbRép_rcm USING (idq, noq)
LEFT JOIN nbRép_ro USING (idq, noQ)
ORDER BY idq, noq, nochoix;