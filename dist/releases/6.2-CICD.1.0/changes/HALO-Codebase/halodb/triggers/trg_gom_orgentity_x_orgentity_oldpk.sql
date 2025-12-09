-- liquibase formatted sql
-- changeset HALODB:1764329807043 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentity_x_orgentity_oldpk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentity_x_orgentity_oldpk.sql:null:6d413aa7816908b0aeee2c2006ff12a4888ae619:create

create or replace editionable trigger halodb.trg_gom_orgentity_x_orgentity_oldpk before
    insert on halodb.gom_orgentity_x_orgentity
    for each row
begin
    if :new.oxo_id is null then
        select
            halo.gom_orgentity_x_orgentity_seq.nextval
        into :new.oxo_id
        from
            sys.dual;

    end if;
end;
/

alter trigger halodb.trg_gom_orgentity_x_orgentity_oldpk disable;

