create or replace editionable trigger halodb.trg_gom_rms_x_risk_last_modified before
    insert or update on halodb.gom_rms_x_risk
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rms_x_risk_last_modified enable;


-- sqlcl_snapshot {"hash":"744f054e01cd92bef9ee1fcb1523a9f326650d5c","type":"TRIGGER","name":"TRG_GOM_RMS_X_RISK_LAST_MODIFIED","schemaName":"HALODB","sxml":""}