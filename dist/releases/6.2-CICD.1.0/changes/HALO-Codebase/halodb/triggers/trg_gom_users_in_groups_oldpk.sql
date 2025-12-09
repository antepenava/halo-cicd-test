-- liquibase formatted sql
-- changeset HALODB:1764329825823 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_users_in_groups_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_users_in_groups_oldpk.sql:null:883e2734a218c277e548e2bb797abbb51da586cf:create

create or replace editionable trigger halodb.trg_gom_users_in_groups_oldpk before
    insert on halodb.gom_users_in_groups
    for each row
begin
    if :new.users_in_groups_id is null then
        select
            halo.gom_users_in_groups_seq.nextval
        into :new.users_in_groups_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_users_in_groups_oldpk enable;

