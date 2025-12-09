create or replace editionable trigger halodb.trg_mir_device_info_deleted before
    delete on halodb.mir_device_info
    for each row
begin
    insert into mir_device_info_delete_log (
        pk,
        mir_device_info_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_device_info_delete_log_pk.nextval,
               :old.mir_device_info_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_device_info_deleted enable;


-- sqlcl_snapshot {"hash":"7fc90b510f78952ef94a887d32ec95fe6f214df5","type":"TRIGGER","name":"TRG_MIR_DEVICE_INFO_DELETED","schemaName":"HALODB","sxml":""}