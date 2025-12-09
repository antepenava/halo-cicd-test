create or replace editionable trigger halodb.trg_gom_e2br3_e_x_references_last_modified before
    insert or update on halodb.gom_e2br3_e_x_references
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_e_x_references_last_modified enable;


-- sqlcl_snapshot {"hash":"2fdd2a8dd61885419ae04825a49964700500ebb0","type":"TRIGGER","name":"TRG_GOM_E2BR3_E_X_REFERENCES_LAST_MODIFIED","schemaName":"HALODB","sxml":""}