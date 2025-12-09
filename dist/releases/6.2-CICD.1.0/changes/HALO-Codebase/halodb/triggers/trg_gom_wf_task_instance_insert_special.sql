-- liquibase formatted sql
-- changeset HALODB:1764329827344 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_task_instance_insert_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_task_instance_insert_special.sql:null:a01c0d891bb0540041bcf1743d34201644226bd9:create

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

