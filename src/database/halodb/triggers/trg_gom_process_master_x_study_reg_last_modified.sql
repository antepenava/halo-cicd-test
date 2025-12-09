create or replace editionable trigger halodb.trg_gom_process_master_x_study_reg_last_modified before
    insert or update on halodb.gom_process_master_x_study_reg
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_x_study_reg_last_modified enable;


-- sqlcl_snapshot {"hash":"59e410287d5a765dda9a6bfc955736891d471692","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_STUDY_REG_LAST_MODIFIED","schemaName":"HALODB","sxml":""}