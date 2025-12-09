create or replace editionable trigger halodb.trg_gom_risk_x_rmm_last_modified before
    insert or update on halodb.gom_risk_x_rmm
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_risk_x_rmm_last_modified enable;


-- sqlcl_snapshot {"hash":"4bd0e2782f4139fb4769f95eb01e5daa5a533ccf","type":"TRIGGER","name":"TRG_GOM_RISK_X_RMM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}