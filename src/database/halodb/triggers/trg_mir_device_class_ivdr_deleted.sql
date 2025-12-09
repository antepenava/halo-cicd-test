create or replace editionable trigger halodb.trg_mir_device_class_ivdr_deleted before
    delete on halodb.mir_device_class_ivdr
    for each row
begin
    insert into mir_device_class_ivdr_delete_log (
        pk,
        mir_device_class_ivdr_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_device_class_ivdr_delete_log_pk.nextval,
               :old.mir_device_class_ivdr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_device_class_ivdr_deleted enable;


-- sqlcl_snapshot {"hash":"ea081949caae58ab95d1e72b18e1c3be22ba5c6a","type":"TRIGGER","name":"TRG_MIR_DEVICE_CLASS_IVDR_DELETED","schemaName":"HALODB","sxml":""}