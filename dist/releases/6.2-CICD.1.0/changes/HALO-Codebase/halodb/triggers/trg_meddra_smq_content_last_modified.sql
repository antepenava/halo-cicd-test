-- liquibase formatted sql
-- changeset HALODB:1764329831493 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_content_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_content_last_modified.sql:null:6497337d4da086b4bb2c208c3d2a7dd3e555ad9f:create

create or replace editionable trigger halodb.trg_meddra_smq_content_last_modified before
    insert or update on halodb.meddra_smq_content
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_content_last_modified enable;

