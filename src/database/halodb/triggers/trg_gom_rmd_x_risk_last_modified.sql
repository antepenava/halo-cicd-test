create or replace editionable trigger halodb.trg_gom_rmd_x_risk_last_modified before
    insert or update on halodb.gom_rmd_x_risk
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rmd_x_risk_last_modified enable;


-- sqlcl_snapshot {"hash":"15db1eb850002b04bfce9ee39665ed16cf18ff8f","type":"TRIGGER","name":"TRG_GOM_RMD_X_RISK_LAST_MODIFIED","schemaName":"HALODB","sxml":""}