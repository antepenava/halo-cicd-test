-- liquibase formatted sql
-- changeset HALODB:1764329741199 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_capa_x_group_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_capa_x_group_oldpk.sql:null:cd0fb211f79f78525e622001be0543ce17c722d5:create

create or replace editionable trigger halodb.trg_gom_capa_x_group_oldpk before
    insert on halodb.gom_capa_x_group
    for each row
begin
    if :new.cxg_id is null then
        select
            halo.gom_capa_x_group_seq.nextval
        into :new.cxg_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_capa_x_group_oldpk enable;

