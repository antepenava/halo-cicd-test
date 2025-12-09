create or replace editionable trigger halodb.trg_mir_device_info_distrib_deleted before
    delete on halodb.mir_device_info_distrib
    for each row
begin
    insert into mir_device_info_distrib_delete_log (
        pk,
        mir_device_info_distrib_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_device_info_distrib_delete_log_pk.nextval,
               :old.mir_device_info_distrib_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_device_info_distrib_deleted enable;


-- sqlcl_snapshot {"hash":"2b14be8dd032015bb74c5ec18da76b04a7fed44a","type":"TRIGGER","name":"TRG_MIR_DEVICE_INFO_DISTRIB_DELETED","schemaName":"HALODB","sxml":""}