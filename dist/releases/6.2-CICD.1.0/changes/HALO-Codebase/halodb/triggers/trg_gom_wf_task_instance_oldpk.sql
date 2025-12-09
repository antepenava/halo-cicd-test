-- liquibase formatted sql
-- changeset HALODB:1764329827424 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_task_instance_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_task_instance_oldpk.sql:null:f77d1c5e3b4953465054b6e6218cb12352dd0271:create

create or replace editionable trigger halodb.trg_gom_wf_task_instance_oldpk before
    insert on halodb.gom_wf_task_instance
    for each row
begin
    if :new.wf_task_instance_id is null then
        select
            halo.gom_wf_task_instance_seq.nextval
        into :new.wf_task_instance_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_wf_task_instance_oldpk enable;

