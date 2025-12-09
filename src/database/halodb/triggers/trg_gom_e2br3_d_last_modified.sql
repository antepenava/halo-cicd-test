create or replace editionable trigger halodb.trg_gom_e2br3_d_last_modified before
    insert or update on halodb.gom_e2br3_d
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_last_modified enable;


-- sqlcl_snapshot {"hash":"1e47710177d2533cf4b88f3a2a53fa425dbbb903","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_LAST_MODIFIED","schemaName":"HALODB","sxml":""}