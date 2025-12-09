create or replace editionable trigger halodb.trg_gom_wf_task_notifications_deleted before
    delete on halodb.gom_wf_task_notifications
    for each row
begin
    insert into gom_wf_task_notifications_delete_log (
        pk,
        gom_wf_task_notifications_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_wf_task_notifications_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_wf_task_notifications_deleted enable;


-- sqlcl_snapshot {"hash":"479b6dcd049ccc9fb48ab7849568217091497616","type":"TRIGGER","name":"TRG_GOM_WF_TASK_NOTIFICATIONS_DELETED","schemaName":"HALODB","sxml":""}