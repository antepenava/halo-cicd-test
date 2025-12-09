-- liquibase formatted sql
-- changeset HALODB:1764329735991 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_adr_safety_report_rfi_field_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_adr_safety_report_rfi_field_last_modified.sql:null:f4c8fe9f9f8e03544ffb711141dd1a665b3f5fab:create

create or replace editionable trigger halodb.trg_adr_safety_report_rfi_field_last_modified before
    insert or update on halodb.adr_safety_report_rfi_field
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_adr_safety_report_rfi_field_last_modified enable;

