-- liquibase formatted sql
-- changeset HALODB:1764329835929 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_contact_info_reporter_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_contact_info_reporter_last_modified.sql:null:d0453ae99a8d418e5474d447bc14a64af8f4bae5:create

create or replace editionable trigger halodb.trg_mir_contact_info_reporter_last_modified before
    insert or update on halodb.mir_contact_info_reporter
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_contact_info_reporter_last_modified enable;

