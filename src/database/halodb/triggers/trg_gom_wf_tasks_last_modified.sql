create or replace editionable trigger halodb.trg_gom_wf_tasks_last_modified before
    insert or update on halodb.gom_wf_tasks
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_wf_tasks_last_modified enable;


-- sqlcl_snapshot {"hash":"83230123b31bf89a995365f9d150ff1b5d5837ad","type":"TRIGGER","name":"TRG_GOM_WF_TASKS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}