-- liquibase formatted sql
-- changeset HALODB:1764329847568 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_initial_reporter_info_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_initial_reporter_info_last_modified.sql:null:767ffdb3d757a0b9fffa796f4f7969bb72586a60:create

create or replace editionable trigger halodb.trg_mir_initial_reporter_info_last_modified before
    insert or update on halodb.mir_initial_reporter_info
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_initial_reporter_info_last_modified enable;

