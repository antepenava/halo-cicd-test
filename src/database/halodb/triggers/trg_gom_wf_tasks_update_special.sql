create or replace editionable trigger halodb.trg_gom_wf_tasks_update_special before
    insert or update on halodb.gom_wf_tasks
    for each row
begin
    :new.wf_task_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_wf_tasks_update_special enable;


-- sqlcl_snapshot {"hash":"ad5c3a7f2acae3f56b1ec19cb2e67b3b20fe6e78","type":"TRIGGER","name":"TRG_GOM_WF_TASKS_UPDATE_SPECIAL","schemaName":"HALODB","sxml":""}