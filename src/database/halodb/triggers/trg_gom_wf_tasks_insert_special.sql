create or replace editionable trigger halodb.trg_gom_wf_tasks_insert_special before
    insert on halodb.gom_wf_tasks
    for each row
begin
    :new.wf_task_createtime := current_date;
    :new.wf_task_lastchanged := current_date;
    :new.wf_task_disabled := nvl(:new.wf_task_disabled,
                                 0);
end;
/

alter trigger halodb.trg_gom_wf_tasks_insert_special enable;


-- sqlcl_snapshot {"hash":"984a68ea3f4166974fd51bad55597f00be8dff6b","type":"TRIGGER","name":"TRG_GOM_WF_TASKS_INSERT_SPECIAL","schemaName":"HALODB","sxml":""}