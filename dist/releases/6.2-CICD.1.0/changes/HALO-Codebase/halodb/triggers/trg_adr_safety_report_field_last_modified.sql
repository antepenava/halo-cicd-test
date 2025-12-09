-- liquibase formatted sql
-- changeset HALODB:1764329735784 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_adr_safety_report_field_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_adr_safety_report_field_last_modified.sql:null:54ea787088055554e224ed0e46b2c22b443cdffd:create

create or replace editionable trigger halodb.trg_adr_safety_report_field_last_modified before
    insert or update on halodb.adr_safety_report_field
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_adr_safety_report_field_last_modified enable;

