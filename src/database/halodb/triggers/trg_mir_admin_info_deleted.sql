create or replace editionable trigger halodb.trg_mir_admin_info_deleted before
    delete on halodb.mir_admin_info
    for each row
begin
    insert into mir_admin_info_delete_log (
        pk,
        mir_admin_info_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_admin_info_delete_log_pk.nextval,
               :old.mir_admin_info_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_admin_info_deleted enable;


-- sqlcl_snapshot {"hash":"f9df23c192899f3c2ec86fcc455d1c6e2d474075","type":"TRIGGER","name":"TRG_MIR_ADMIN_INFO_DELETED","schemaName":"HALODB","sxml":""}