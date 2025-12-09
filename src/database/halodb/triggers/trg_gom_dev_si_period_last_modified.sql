create or replace editionable trigger halodb.trg_gom_dev_si_period_last_modified before
    update on halodb.gom_dev_si_period
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_si_period_last_modified enable;


-- sqlcl_snapshot {"hash":"db03ff0253ab471b8f4f722dde263912f8ef49a0","type":"TRIGGER","name":"TRG_GOM_DEV_SI_PERIOD_LAST_MODIFIED","schemaName":"HALODB","sxml":""}