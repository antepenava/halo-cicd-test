create or replace editionable trigger halodb.trg_gom_wf_task_notifications_last_modified before
    insert or update on halodb.gom_wf_task_notifications
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_wf_task_notifications_last_modified enable;


-- sqlcl_snapshot {"hash":"b0f6986ae3087b240aa37abfcad27aa9791cc87b","type":"TRIGGER","name":"TRG_GOM_WF_TASK_NOTIFICATIONS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}