-- liquibase formatted sql
-- changeset HALODB:1764329879014 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_psr_batch_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_psr_batch_last_modified.sql:null:62efa3d629992b4103c77ffdfb57c89a5440dad6:create

create or replace editionable trigger halodb.trg_psr_batch_last_modified before
    insert or update on halodb.psr_batch
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_psr_batch_last_modified enable;

