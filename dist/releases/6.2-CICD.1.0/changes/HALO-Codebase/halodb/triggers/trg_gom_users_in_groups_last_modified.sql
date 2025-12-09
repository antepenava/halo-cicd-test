-- liquibase formatted sql
-- changeset HALODB:1764329825739 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_users_in_groups_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_users_in_groups_last_modified.sql:null:383f2fb3f85dda2f3ff31f1846be6ba292e41b20:create

create or replace editionable trigger halodb.trg_gom_users_in_groups_last_modified before
    insert or update on halodb.gom_users_in_groups
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_users_in_groups_last_modified enable;

