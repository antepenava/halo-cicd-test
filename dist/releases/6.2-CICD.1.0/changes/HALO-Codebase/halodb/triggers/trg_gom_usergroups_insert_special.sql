-- liquibase formatted sql
-- changeset HALODB:1764329824154 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_usergroups_insert_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_usergroups_insert_special.sql:null:814c7466dfcc385e2ba01af2d8939dfde9ab0a3f:create

create or replace editionable trigger halodb.trg_gom_usergroups_insert_special before
    insert on halodb.gom_usergroups
    for each row
begin
    :new.usergroup_createtime := current_date;
    :new.usergroup_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_usergroups_insert_special enable;

