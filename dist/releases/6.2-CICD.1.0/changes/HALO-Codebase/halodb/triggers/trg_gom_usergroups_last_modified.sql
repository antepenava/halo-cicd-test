-- liquibase formatted sql
-- changeset HALODB:1764329824243 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_usergroups_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_usergroups_last_modified.sql:null:78ba0cab4532e18930592f7449695b7c3e375b73:create

create or replace editionable trigger halodb.trg_gom_usergroups_last_modified before
    insert or update on halodb.gom_usergroups
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_usergroups_last_modified enable;

