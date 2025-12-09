-- liquibase formatted sql
-- changeset HALODB:1764329819360 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_schedule_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_schedule_oldpk.sql:null:e823022a9f7457d9ff34a86718722b11b4968a9d:create

create or replace editionable trigger halodb.trg_gom_schedule_oldpk before
    insert on halodb.gom_schedule
    for each row
begin
    if :new.schedule_id is null then
        select
            halo.gom_schedule_seq.nextval
        into :new.schedule_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_schedule_oldpk enable;

