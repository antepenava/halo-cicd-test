create or replace editionable trigger halodb.trg_mir_dev_ukab_id_num_last_modified before
    insert or update on halodb.mir_dev_ukab_id_num
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_dev_ukab_id_num_last_modified enable;


-- sqlcl_snapshot {"hash":"fb620e0501a59964f691f40235b3482119692a8e","type":"TRIGGER","name":"TRG_MIR_DEV_UKAB_ID_NUM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}