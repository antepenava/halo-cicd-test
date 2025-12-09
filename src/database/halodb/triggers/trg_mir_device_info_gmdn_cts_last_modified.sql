create or replace editionable trigger halodb.trg_mir_device_info_gmdn_cts_last_modified before
    insert or update on halodb.mir_device_info_gmdn_cts
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_device_info_gmdn_cts_last_modified enable;


-- sqlcl_snapshot {"hash":"eb8ab6cef952d7a90cdb5e525808d54193dd9f12","type":"TRIGGER","name":"TRG_MIR_DEVICE_INFO_GMDN_CTS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}