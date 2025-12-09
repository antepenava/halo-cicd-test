create or replace editionable trigger halodb.trg_gom_process_master_linked_records_deleted before
    delete on halodb.gom_process_master_linked_records
    for each row
begin
    insert into gom_process_master_linked_records_delete_log (
        pk,
        gom_process_master_linked_records_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_master_linked_records_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_master_linked_records_deleted enable;


-- sqlcl_snapshot {"hash":"2dc2ddd1116f6394757e8ac7756dfcc6a490efcf","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_LINKED_RECORDS_DELETED","schemaName":"HALODB","sxml":""}