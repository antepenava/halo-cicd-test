create or replace editionable trigger halodb.trg_gom_wf_task_instance_update_special before
    update on halodb.gom_wf_task_instance
    for each row
declare
    l_steptype number;
begin
    :new.wf_task_instance_lastchanged := current_timestamp;
    begin
        select
            wf_task_type
        into l_steptype
        from
            gom_wf_tasks
        where
            wf_task_id = :new.wf_task_instance_taskid;

    exception
        when others then
            null;
    end;

    :new.wf_task_instance_login_user_id := v('APP_USER');
    if :new.wf_task_instance_ltireason is not null then
        :new.wf_task_instance_ltitime := current_timestamp;
    end if;

end;
/

alter trigger halodb.trg_gom_wf_task_instance_update_special enable;


-- sqlcl_snapshot {"hash":"97853eb54379761fd0c2f9a9d416e088c05fdc27","type":"TRIGGER","name":"TRG_GOM_WF_TASK_INSTANCE_UPDATE_SPECIAL","schemaName":"HALODB","sxml":""}