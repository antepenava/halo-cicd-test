create or replace editionable trigger halodb.trg_gom_wf_task_actions_deleted before
    delete on halodb.gom_wf_task_actions
    for each row
begin
    insert into gom_wf_task_actions_delete_log (
        pk,
        gom_wf_task_actions_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_wf_task_actions_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_wf_task_actions_deleted enable;


-- sqlcl_snapshot {"hash":"a95dbb3a185b12cfa0054df789020552b5b1a7c0","type":"TRIGGER","name":"TRG_GOM_WF_TASK_ACTIONS_DELETED","schemaName":"HALODB","sxml":""}