create or replace editionable trigger halodb.trg_gom_rms_x_product_last_modified before
    insert or update on halodb.gom_rms_x_product
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rms_x_product_last_modified enable;


-- sqlcl_snapshot {"hash":"cb370f6ffff66caa0aefea547e78617c8cafb504","type":"TRIGGER","name":"TRG_GOM_RMS_X_PRODUCT_LAST_MODIFIED","schemaName":"HALODB","sxml":""}