create or replace editionable trigger halodb.trg_gom_process_child_deleted before
    delete on halodb.gom_process_child
    for each row
begin
    insert into gom_process_child_delete_log (
        pk,
        gom_process_child_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_child_delete_log_pk.nextval,
               :old.child_unique_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_child_deleted enable;


-- sqlcl_snapshot {"hash":"f6b7e42e60323e857a3a8bf0c381cdac22bae7b1","type":"TRIGGER","name":"TRG_GOM_PROCESS_CHILD_DELETED","schemaName":"HALODB","sxml":""}