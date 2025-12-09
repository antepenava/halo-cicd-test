-- liquibase formatted sql
-- changeset HALODB:1764329736062 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_adr_safety_report_rfi_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_adr_safety_report_rfi_last_modified.sql:null:79cf7cb1c4398afab906eebef44e0f4ed3006f68:create

create or replace editionable trigger halodb.trg_adr_safety_report_rfi_last_modified before
    insert or update on halodb.adr_safety_report_rfi
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_adr_safety_report_rfi_last_modified enable;

