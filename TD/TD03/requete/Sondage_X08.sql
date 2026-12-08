/*
Objectif
  Pour chacun des questionnaires, déterminer les trois paires de réponses les plus souvent
présentes dans les formulaires.
Prédicat
  La paire "idq" "noq" "nochoix", "idq" "noq" "nochoix" occure "occurence" fois à "occurencePourcent" %.
*/
-- X08
WITH reponseSelect AS (
    SELECT idq, noq, nochoix
    FROM reponse
    JOIN rcm USING (idq, matricule, noq)
),
toutePaires AS (
    SELECT r1.idq AS idq1, r1.noq AS noq1, r1.nochoix AS nochoix1, r2.idq AS idq2, r2.noq AS noq2, r2.nochoix as nochoix2
    FROM reponseSelect AS r1
    CROSS JOIN reponseSelect AS r2
    WHERE (r1.idq, r1.noq) != (r2.idq, r2.noq) AND (r1.idq = r2.idq) AND (r1.noq < r2.noq)
),
pairecompteAbs AS (
    SELECT idq1, noq1, idq2, noq2, nochoix1, nochoix2, count((nochoix1, nochoix2)) AS freqAbs
    FROM toutePaires
    WHERE (idq1, noq1) != (idq2, noq2) AND (idq1 = idq2) AND (noq1 < noq2)
    GROUP BY idq1, noq1, idq2, noq2, nochoix1, nochoix2
    ORDER BY idq1, idq2, noq1, noq2
),
pairecompteRel AS (
    SELECT pabs.idq1, pabs.noq1, pabs.idq2, pabs.noq2, cast(pabs.freqAbs AS float)/count(tp.idq1)*100 AS freqRel
    FROM toutePaires AS tp, pairecompteAbs AS pabs
    GROUP BY pabs.idq1, pabs.noq1, pabs.idq2, pabs.noq2, pabs.freqAbs
    ORDER BY idq1, idq2, noq1, noq2
)
SELECT idq1, noq1, idq2, noq2, nochoix1, nochoix2, freqAbs, freqRel
FROM pairecompteAbs
JOIN pairecompteRel USING (idq1, noq1, idq2, noq2)
ORDER BY freqAbs DESC
LIMIT 3