create or replace editionable trigger halodb.trg_gom_process_master_deleted before
    delete on halodb.gom_process_master
    for each row
begin
    insert into gom_process_master_delete_log (
        pk,
        gom_process_master_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_master_delete_log_pk.nextval,
               :old.gom_process_master_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_master_deleted enable;


-- sqlcl_snapshot {"hash":"dda06079917553f91fc63d785a965630edc8e6d3","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_DELETED","schemaName":"HALODB","sxml":""}