/*
==============================================================================
                                      Y03
                               Définir une vue
==============================================================================

Choix_a_corriger : Présenter les questions de type QCM ou QCMO dont les choix ne sont pas correctement numérotés
 au sens de la fonction Choix_corrects.
*/
CREATE OR REPLACE VIEW Choix_a_corriger (idq, noq) AS
    SELECT idq, noq
    FROM question
    WHERE NOT choix_corrects(idq, noq) AND typeq != 'QO';

SELECT * FROM Choix_a_corriger;