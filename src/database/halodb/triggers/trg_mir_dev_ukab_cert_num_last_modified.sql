create or replace editionable trigger halodb.trg_mir_dev_ukab_cert_num_last_modified before
    insert or update on halodb.mir_dev_ukab_cert_num
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_dev_ukab_cert_num_last_modified enable;


-- sqlcl_snapshot {"hash":"2507ec08f66bab0d01e2476e1e99cf6e040b6d79","type":"TRIGGER","name":"TRG_MIR_DEV_UKAB_CERT_NUM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}