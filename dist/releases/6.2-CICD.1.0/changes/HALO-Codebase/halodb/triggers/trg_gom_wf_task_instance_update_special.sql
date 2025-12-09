-- liquibase formatted sql
-- changeset HALODB:1764329827532 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_task_instance_update_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_task_instance_update_special.sql:null:9061739420989389c4826747b57972f62937ef49:create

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

