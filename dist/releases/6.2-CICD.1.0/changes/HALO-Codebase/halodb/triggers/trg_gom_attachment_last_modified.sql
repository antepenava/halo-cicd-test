-- liquibase formatted sql
-- changeset HALODB:1764329740678 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_attachment_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_attachment_last_modified.sql:null:467b0f3cc8facae5e526266da9c561a0c3430750:create

create or replace editionable trigger halodb.trg_gom_attachment_last_modified before
    insert or update on halodb.gom_attachment
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_attachment_last_modified enable;

