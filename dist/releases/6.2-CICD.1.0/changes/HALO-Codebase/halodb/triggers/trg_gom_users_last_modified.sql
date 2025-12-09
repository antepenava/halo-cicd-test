-- liquibase formatted sql
-- changeset HALODB:1764329825903 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_users_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_users_last_modified.sql:null:eddefaf8d5d8c6c202418f2e355af15c999a72c6:create

create or replace editionable trigger halodb.trg_gom_users_last_modified before
    insert or update on halodb.gom_users
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_users_last_modified enable;

