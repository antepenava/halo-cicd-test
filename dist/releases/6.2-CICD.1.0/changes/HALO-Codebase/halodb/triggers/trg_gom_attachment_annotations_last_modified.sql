-- liquibase formatted sql
-- changeset HALODB:1764329739665 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_attachment_annotations_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_attachment_annotations_last_modified.sql:null:cb9aeb2dd192fe9c1dc6189d0bae9d75ab24b1e2:create

create or replace editionable trigger halodb.trg_gom_attachment_annotations_last_modified before
    insert or update on halodb.gom_attachment_annotations
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_attachment_annotations_last_modified enable;

