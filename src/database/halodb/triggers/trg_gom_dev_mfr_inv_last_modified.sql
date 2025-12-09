create or replace editionable trigger halodb.trg_gom_dev_mfr_inv_last_modified before
    insert or update on halodb.gom_dev_mfr_inv
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_dev_mfr_inv_last_modified enable;


-- sqlcl_snapshot {"hash":"f8b3f29cc11c113ad27fb5ab8a846eef92175f66","type":"TRIGGER","name":"TRG_GOM_DEV_MFR_INV_LAST_MODIFIED","schemaName":"HALODB","sxml":""}