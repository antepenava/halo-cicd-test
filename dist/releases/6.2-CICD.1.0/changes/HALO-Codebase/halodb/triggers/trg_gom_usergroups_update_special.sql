-- liquibase formatted sql
-- changeset HALODB:1764329824419 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_usergroups_update_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_usergroups_update_special.sql:null:f9125fda83902d0385d3603561b43d0a0b41e47f:create

create or replace editionable trigger halodb.trg_gom_usergroups_update_special before
    insert or update on halodb.gom_usergroups
    for each row
begin
    :new.usergroup_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_usergroups_update_special enable;

