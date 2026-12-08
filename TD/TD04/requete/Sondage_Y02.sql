/*
============================================================================== B
                                      Y02
                              Définir des fonctions.
--------------------------------------------------------------------------------
Choix_nb (idQ, noQ) : INTEGER ;
Retourne le nombre de choix de la question noQ du questionnaire idQ.

Choix_corrects (idQ, noQ) : BOOLEAN ;
Retourne vrai si et seulement si les choix de la question noQ du questionnaire idQ
sont numérotés de 1 à n, où n est le nombre de choix de la question
(il s’agit de vérifier les valeurs des attributs noChoix idoines).

Réponse_legitime (idQ, noQ, matR) : BOOLEAN ;
Retourner vrai si et seulement si la réponse respecte les règles suivantes :

- pas de RCM et RO simultanément;
- QCM  -> RCM seulement;
- QO   -> RO seulement;
- QCMO -> RCM ou RO;
- numéro de choix légitime pour une RCM;
- réponse présente si la question est obligatoire;
- saisie comprise entre ouverture et fermeture.
============================================================================== B
*/
--DROP FUNCTION Choix_nb(val_idq idquestionnaire, val_noq noquestion);
CREATE OR REPLACE FUNCTION Choix_nb (val_idq idquestionnaire, val_noq noquestion)
    RETURNs INTEGER
    LANGUAGE sql AS
    $$
    SELECT count(nochoix) AS nombreChoix
    FROM choixqcm
    WHERE idq = val_idq AND noq = val_noq
    $$;

SELECT * FROM Choix_nb('Q000001'::idquestionnaire, 5::noquestion);

CREATE OR REPLACE FUNCTION Choix_corrects (val_idq idquestionnaire, val_noq noquestion)
    RETURNS BOOLEAN
    LANGUAGE sql AS
    $$
        SELECT COALESCE(MIN(nochoix) = 1 AND MAX(nochoix) = COUNT(DISTINCT nochoix), FALSE)
        FROM choixqcm
        WHERE idq = val_idq AND noq = val_noq;
    $$;

SELECT * FROM choixqcm WHERE Choix_corrects(idq::idquestionnaire, noq::noquestion) AND idq = 'Q000001' AND noq = 1;


CREATE OR REPLACE FUNCTION Réponse_legitime (val_idq idquestionnaire, val_noq noquestion, val_matR matricule)
    RETURNS BOOLEAN
    LANGUAGE sql AS
    $$
    WITH pas_rcm_ro AS (
        SELECT count(*) = 0 AS verif
        FROM rcm
        CROSS JOIN ro
        WHERE ro.idq = val_idq AND ro.noq = val_noq AND rcm.idq = val_idq AND rcm.noq = val_noq AND rcm.matricule = val_matR
    ),
    qcm_vers_rcm AS (
        SELECT count(*) = 0 AS verif
        FROM ro
        JOIN question USING (idq, noq)
        WHERE typeq = 'QCM' AND idq = val_idq AND noq = val_noq AND matricule = val_matR
    ),
    qo_vers_ro AS (
        SELECT count(*) = 0 AS verif
        FROM rcm
        JOIN question USING (idq, noq)
        WHERE typeq = 'QO' AND idq = val_idq AND noq = val_noq AND matricule = val_matR
    ),
    qcmo_vers_rcm_ro AS (
        SELECT count(rcm) = 0 or count(ro) = 0 AS verif
        FROM rcm, ro
        JOIN question USING (idq, noq)
        WHERE typeq = 'QCMO' AND rcm.idq = val_idq AND ro.idq = val_idq AND rcm.noq = val_noq AND ro.noq = val_noq AND ro.matricule = val_matR AND rcm.matricule = val_matR
    ),
    max_choix AS (
        SELECT max(nochoix) AS maxchoix
        FROM choixqcm
        WHERE (idq = val_idq) AND (noq = val_noq)
    ),
    choix_legitime_rcm AS (
        SELECT count(*) > 0 AS verif
        FROM rcm
        JOIN choixqcm USING (idq, noq, nochoix)
        WHERE (nochoix BETWEEN 1 AND (SELECT maxchoix FROM max_choix)) AND idq = val_idq AND noq = val_noq AND matricule = val_matR
    ),
    reponse_oblige AS (
        SELECT count(rcm) > 0 OR count(ro) > 0 AS verif
        FROM rcm, ro
        JOIN question USING (idq, noq)
        WHERE obligatoire AND rcm.idq = val_idq AND ro.idq = val_idq AND rcm.noq = val_noq AND ro.noq = val_noq AND ro.matricule = val_matR AND rcm.matricule = val_matR
    ),
    saisie_ok AS (
        SELECT count(*) > 0 AS verif
        FROM reponse
        JOIN questionnaire USING (idq)
        WHERE saisie BETWEEN ouverture AND fermeture AND idq = val_idq AND noq = val_noq AND matricule = val_matR
    )
    SELECT pas_rcm_ro.verif AND qcm_vers_rcm.verif AND qo_vers_ro.verif AND qcmo_vers_rcm_ro.verif AND choix_legitime_rcm.verif AND reponse_oblige.verif AND saisie_ok.verif
    FROM pas_rcm_ro, qcm_vers_rcm, qo_vers_ro,  qcmo_vers_rcm_ro, choix_legitime_rcm, reponse_oblige, saisie_ok
    $$;

SELECT * FROM Réponse_legitime('Q000001'::idquestionnaire, 1::noquestion, '01957627'::matricule)