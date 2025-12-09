create or replace editionable trigger halodb.trg_mir_device_class_ivdr_last_modified before
    insert or update on halodb.mir_device_class_ivdr
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_device_class_ivdr_last_modified enable;


-- sqlcl_snapshot {"hash":"e6c00a48124424562646ad53ca7358316cd3eba0","type":"TRIGGER","name":"TRG_MIR_DEVICE_CLASS_IVDR_LAST_MODIFIED","schemaName":"HALODB","sxml":""}