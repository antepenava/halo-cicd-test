-- liquibase formatted sql
-- changeset HALODB:1764329823143 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_other_organizations_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_other_organizations_last_modified.sql:null:3f6c8e6dd6dbaad7cb5e0b13fbd0ecd69dd2f156:create

create or replace editionable trigger halodb.trg_gom_user_other_organizations_last_modified before
    insert or update on halodb.gom_user_other_organizations
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_user_other_organizations_last_modified enable;

