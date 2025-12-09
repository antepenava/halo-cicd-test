create or replace editionable trigger halodb.trg_mir_device_info_last_modified before
    insert or update on halodb.mir_device_info
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_device_info_last_modified enable;


-- sqlcl_snapshot {"hash":"f154fe0def2d6d225d6be0de21d81b98c379632b","type":"TRIGGER","name":"TRG_MIR_DEVICE_INFO_LAST_MODIFIED","schemaName":"HALODB","sxml":""}