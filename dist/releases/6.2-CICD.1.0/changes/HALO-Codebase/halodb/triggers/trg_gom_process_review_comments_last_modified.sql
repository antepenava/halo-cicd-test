-- liquibase formatted sql
-- changeset HALODB:1764329813454 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_review_comments_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_review_comments_last_modified.sql:null:e8f17236ffd40c6817bfa0c2cbb7c2e99b03183f:create

create or replace editionable trigger halodb.trg_gom_process_review_comments_last_modified before
    insert or update on halodb.gom_process_review_comments
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_process_review_comments_last_modified enable;

