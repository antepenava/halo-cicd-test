-- liquibase formatted sql
-- changeset HALODB:1764329824331 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_usergroups_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_usergroups_oldpk.sql:null:88c1e62e681858d13009c51c0f7af2b230f89401:create

create or replace editionable trigger halodb.trg_gom_usergroups_oldpk before
    insert on halodb.gom_usergroups
    for each row
begin
    if :new.usergroup_id is null then
        select
            halo.gom_usergroups_seq.nextval
        into :new.usergroup_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_usergroups_oldpk enable;

