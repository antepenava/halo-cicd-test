create or replace editionable trigger halodb.trg_gom_process_master_x_product_last_modified before
    insert or update on halodb.gom_process_master_x_product
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_master_x_product_last_modified enable;


-- sqlcl_snapshot {"hash":"eece101653ed9db785ea5be58e04ce093d609f18","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_PRODUCT_LAST_MODIFIED","schemaName":"HALODB","sxml":""}