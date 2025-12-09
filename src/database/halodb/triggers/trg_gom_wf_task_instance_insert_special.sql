create or replace editionable trigger halodb.trg_gom_wf_task_instance_insert_special before
    insert on halodb.gom_wf_task_instance
    for each row
begin
    :new.wf_task_instance_createtime := current_timestamp;
    :new.wf_task_instance_lastchanged := current_timestamp;
    :new.wf_task_instance_login_user_id := v('APP_USER');
end;
/

alter trigger halodb.trg_gom_wf_task_instance_insert_special enable;


-- sqlcl_snapshot {"hash":"e67ce101e9b6f37777a58f4670b6145cfd37e362","type":"TRIGGER","name":"TRG_GOM_WF_TASK_INSTANCE_INSERT_SPECIAL","schemaName":"HALODB","sxml":""}