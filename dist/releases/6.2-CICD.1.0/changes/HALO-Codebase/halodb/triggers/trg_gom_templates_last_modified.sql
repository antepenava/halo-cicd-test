-- liquibase formatted sql
-- changeset HALODB:1764329821837 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_templates_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_templates_last_modified.sql:null:5456b81aef98d7b298f6046811587c7778a8f707:create

create or replace editionable trigger halodb.trg_gom_templates_last_modified before
    insert or update on halodb.gom_templates
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_templates_last_modified enable;

