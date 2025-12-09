create or replace editionable trigger halodb.trg_mir_device_info_gmdn_cts_deleted before
    delete on halodb.mir_device_info_gmdn_cts
    for each row
begin
    insert into mir_device_info_gmdn_cts_delete_log (
        pk,
        mir_device_info_gmdn_cts_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_device_info_gmdn_cts_delete_log_pk.nextval,
               :old.mir_device_info_gmdn_cts_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_device_info_gmdn_cts_deleted enable;


-- sqlcl_snapshot {"hash":"db80f5e046d877888d5cf1f5f810d37d418f808e","type":"TRIGGER","name":"TRG_MIR_DEVICE_INFO_GMDN_CTS_DELETED","schemaName":"HALODB","sxml":""}