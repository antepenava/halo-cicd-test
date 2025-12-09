create or replace editionable trigger halodb.trg_gom_process_master_x_product_deleted before
    delete on halodb.gom_process_master_x_product
    for each row
begin
    insert into gom_process_master_x_product_delete_log (
        pk,
        gom_process_master_x_product_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_master_x_product_delete_log_pk.nextval,
               :old.oxp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_master_x_product_deleted enable;


-- sqlcl_snapshot {"hash":"0b3c3eab54710b574f49fa7545acf5066cea7558","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_PRODUCT_DELETED","schemaName":"HALODB","sxml":""}