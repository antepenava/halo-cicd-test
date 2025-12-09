create or replace editionable trigger halodb.trg_gom_rmd_x_rmm_last_modified before
    insert or update on halodb.gom_rmd_x_rmm
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rmd_x_rmm_last_modified enable;


-- sqlcl_snapshot {"hash":"4a0dd0ba604a13f546ef9d58f08b6367fedf22fc","type":"TRIGGER","name":"TRG_GOM_RMD_X_RMM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}