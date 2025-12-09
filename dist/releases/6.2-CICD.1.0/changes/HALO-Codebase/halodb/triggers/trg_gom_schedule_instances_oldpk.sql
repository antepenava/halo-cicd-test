-- liquibase formatted sql
-- changeset HALODB:1764329819208 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_schedule_instances_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_schedule_instances_oldpk.sql:null:cf3f9ea12a90d070571868a526db04d4b0c4dab9:create

create or replace editionable trigger halodb.trg_gom_schedule_instances_oldpk before
    insert on halodb.gom_schedule_instances
    for each row
begin
    if :new.schedule_instance_id is null then
        select
            halo.gom_schedule_instances_seq.nextval
        into :new.schedule_instance_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_schedule_instances_oldpk enable;

