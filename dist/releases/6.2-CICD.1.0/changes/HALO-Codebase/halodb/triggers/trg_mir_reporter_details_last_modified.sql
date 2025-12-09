-- liquibase formatted sql
-- changeset HALODB:1764329856648 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_reporter_details_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_reporter_details_last_modified.sql:null:82c721b16911db0468419a0394de68b2ddabdeab:create

create or replace editionable trigger halodb.trg_mir_reporter_details_last_modified before
    insert or update on halodb.mir_reporter_details
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_reporter_details_last_modified enable;

