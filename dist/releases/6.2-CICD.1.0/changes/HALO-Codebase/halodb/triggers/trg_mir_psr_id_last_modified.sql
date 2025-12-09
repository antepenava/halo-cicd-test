-- liquibase formatted sql
-- changeset HALODB:1764329853797 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_psr_id_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_psr_id_last_modified.sql:null:f8b12748006ede1356aa042a8b5eb18dcf7fe40d:create

create or replace editionable trigger halodb.trg_mir_psr_id_last_modified before
    insert or update on halodb.mir_psr_id
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_psr_id_last_modified enable;

