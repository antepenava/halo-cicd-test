create or replace editionable trigger halodb.trg_mir_device_class_mdr_deleted before
    delete on halodb.mir_device_class_mdr
    for each row
begin
    insert into mir_device_class_mdr_delete_log (
        pk,
        mir_device_class_mdr_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_device_class_mdr_delete_log_pk.nextval,
               :old.mir_device_class_mdr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_device_class_mdr_deleted enable;


-- sqlcl_snapshot {"hash":"541c6782a37fe8afb79844eeb33748b19dd4959d","type":"TRIGGER","name":"TRG_MIR_DEVICE_CLASS_MDR_DELETED","schemaName":"HALODB","sxml":""}