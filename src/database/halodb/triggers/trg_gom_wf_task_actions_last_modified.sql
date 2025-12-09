create or replace editionable trigger halodb.trg_gom_wf_task_actions_last_modified before
    insert or update on halodb.gom_wf_task_actions
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_wf_task_actions_last_modified enable;


-- sqlcl_snapshot {"hash":"377c3aecdfe46f2579b44ab411c9405f56869e36","type":"TRIGGER","name":"TRG_GOM_WF_TASK_ACTIONS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}