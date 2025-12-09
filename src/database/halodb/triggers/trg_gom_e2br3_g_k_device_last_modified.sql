create or replace editionable trigger halodb.trg_gom_e2br3_g_k_device_last_modified before
    insert or update on halodb.gom_e2br3_g_k_device
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_g_k_device_last_modified enable;


-- sqlcl_snapshot {"hash":"7db810453d7403c184e318b352364a01010f794f","type":"TRIGGER","name":"TRG_GOM_E2BR3_G_K_DEVICE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}