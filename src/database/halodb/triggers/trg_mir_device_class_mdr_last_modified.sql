create or replace editionable trigger halodb.trg_mir_device_class_mdr_last_modified before
    insert or update on halodb.mir_device_class_mdr
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_device_class_mdr_last_modified enable;


-- sqlcl_snapshot {"hash":"cfa25f523109d16c0cd1bc4aeab052009f31e0d3","type":"TRIGGER","name":"TRG_MIR_DEVICE_CLASS_MDR_LAST_MODIFIED","schemaName":"HALODB","sxml":""}