/*
Objectif
  Trouver les choix qui n'ont jamais été retenu.
Prédicat
  Dans le questionnaire "idQ", à la question "noq" décrite par "libelle", le choix de réponse "noChoix" décrit par
  "description" n'a jamais été sélectionné.
Présentation
  Trier en ordre de questionnaire, de question et de choix.
*/
-- X04
SELECT idq, noq, libelle, nochoix, description
FROM choixqcm
LEFT JOIN rcm USING (idq, noq, nochoix)
JOIN question USING (idq, noq)
WHERE matricule is null
ORDER BY idq, noq, nochoix;
