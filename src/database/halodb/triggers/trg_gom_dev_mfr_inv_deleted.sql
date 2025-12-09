create or replace editionable trigger halodb.trg_gom_dev_mfr_inv_deleted before
    delete on halodb.gom_dev_mfr_inv
    for each row
begin
    insert into gom_dev_mfr_inv_delete_log (
        pk,
        gom_dev_mfr_inv_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_dev_mfr_inv_delete_log_pk.nextval,
               :old.gom_dev_mfr_inv_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_dev_mfr_inv_deleted enable;


-- sqlcl_snapshot {"hash":"91dde37a977ef4b3962332d03198b66033f9127b","type":"TRIGGER","name":"TRG_GOM_DEV_MFR_INV_DELETED","schemaName":"HALODB","sxml":""}