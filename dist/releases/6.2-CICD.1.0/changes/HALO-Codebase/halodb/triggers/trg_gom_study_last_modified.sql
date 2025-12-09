-- liquibase formatted sql
-- changeset HALODB:1764329821383 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_study_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_study_last_modified.sql:null:b21c92a28c6a0977a7769e28cb9991ad0a55ca60:create

create or replace editionable trigger halodb.trg_gom_study_last_modified before
    insert or update on halodb.gom_study
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_study_last_modified enable;

