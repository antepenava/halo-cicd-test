create or replace editionable trigger halodb.trg_gom_e2br3_e_last_modified before
    insert or update on halodb.gom_e2br3_e
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_e_last_modified enable;


-- sqlcl_snapshot {"hash":"20b04cdfb8ac610113c5e0d0e4c7458c3f97e41a","type":"TRIGGER","name":"TRG_GOM_E2BR3_E_LAST_MODIFIED","schemaName":"HALODB","sxml":""}