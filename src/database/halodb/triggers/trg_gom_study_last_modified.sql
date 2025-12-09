create or replace editionable trigger halodb.trg_gom_study_last_modified before
    insert or update on halodb.gom_study
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_study_last_modified enable;


-- sqlcl_snapshot {"hash":"87f305db8108aa2a5a7e1c2d9421b78b9b26c249","type":"TRIGGER","name":"TRG_GOM_STUDY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}