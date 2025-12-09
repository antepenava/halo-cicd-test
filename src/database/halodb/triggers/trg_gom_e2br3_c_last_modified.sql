create or replace editionable trigger halodb.trg_gom_e2br3_c_last_modified before
    insert or update on halodb.gom_e2br3_c
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_last_modified enable;


-- sqlcl_snapshot {"hash":"79bc243e80edab2f455e451b6333525f3036ec0c","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_LAST_MODIFIED","schemaName":"HALODB","sxml":""}