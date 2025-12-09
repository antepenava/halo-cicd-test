create or replace editionable trigger halodb.trg_gom_orgentity_x_study_last_modified before
    insert or update on halodb.gom_orgentity_x_study
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_orgentity_x_study_last_modified enable;


-- sqlcl_snapshot {"hash":"63c6e22ecef7395ce2764f297598114d07d05073","type":"TRIGGER","name":"TRG_GOM_ORGENTITY_X_STUDY_LAST_MODIFIED","schemaName":"HALODB","sxml":""}