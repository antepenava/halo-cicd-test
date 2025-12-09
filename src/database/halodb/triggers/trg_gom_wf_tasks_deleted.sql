create or replace editionable trigger halodb.trg_gom_wf_tasks_deleted before
    delete on halodb.gom_wf_tasks
    for each row
begin
    insert into gom_wf_tasks_delete_log (
        pk,
        gom_wf_tasks_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_wf_tasks_delete_log_pk.nextval,
               :old.gom_wf_tasks_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_wf_tasks_deleted enable;


-- sqlcl_snapshot {"hash":"bf19890f32d04b084fd9125fc72234a97c115a6f","type":"TRIGGER","name":"TRG_GOM_WF_TASKS_DELETED","schemaName":"HALODB","sxml":""}