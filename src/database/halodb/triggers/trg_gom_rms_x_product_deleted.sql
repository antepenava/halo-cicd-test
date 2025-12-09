create or replace editionable trigger halodb.trg_gom_rms_x_product_deleted before
    delete on halodb.gom_rms_x_product
    for each row
begin
    insert into gom_rms_x_product_delete_log (
        pk,
        gom_rms_x_product_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rms_x_product_delete_log_pk.nextval,
               :old.rxp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rms_x_product_deleted enable;


-- sqlcl_snapshot {"hash":"294bcf0f68f2e891d80ad2bfbb16b9148fa2787b","type":"TRIGGER","name":"TRG_GOM_RMS_X_PRODUCT_DELETED","schemaName":"HALODB","sxml":""}