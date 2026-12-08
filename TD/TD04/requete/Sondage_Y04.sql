/*
==============================================================================
                                      Y04
                         Ajouter des automatismes
==============================================================================
S'assurer qu'aucune réponse illégitime ne puisse être insérée dans la base de données.

*/
CREATE OR REPLACE FUNCTION fonc_anti_illegitime()
    RETURNS TRIGGER
    LANGUAGE plpgsql AS
    $$
    declare
        val_idq idquestionnaire;
        val_noq noquestion;
        val_mat matricule;
    begin
        select idq, noq, matricule
        into val_idq, val_noq, val_mat
        from new;

        if réponse_legitime(val_idq, val_noq, val_mat) then
            return new;
        else
            raise exception 'La réponse est illégitime';
        end if;
        end;
    $$;

CREATE OR REPLACE TRIGGER anti_illegitime
    AFTER INSERT ON reponse
    EXECUTE FUNCTION fonc_anti_illegitime()