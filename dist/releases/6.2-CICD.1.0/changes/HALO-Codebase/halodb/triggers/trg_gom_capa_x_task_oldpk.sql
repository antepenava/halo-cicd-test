-- liquibase formatted sql
-- changeset HALODB:1764329741613 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_capa_x_task_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_capa_x_task_oldpk.sql:null:b54758aba0fe4682aad5397a5e85a37fa2130eeb:create

create or replace editionable trigger halodb.trg_gom_capa_x_task_oldpk before
    insert on halodb.gom_capa_x_task
    for each row
begin
    if :new.cxt_id is null then
        select
            halo.gom_capa_x_task_seq.nextval
        into :new.cxt_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_capa_x_task_oldpk enable;

