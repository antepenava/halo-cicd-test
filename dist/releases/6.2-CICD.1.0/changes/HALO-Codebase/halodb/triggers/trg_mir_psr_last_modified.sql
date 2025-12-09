-- liquibase formatted sql
-- changeset HALODB:1764329853876 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_psr_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_psr_last_modified.sql:null:12ac693007a46b2816eca2878be8c9824515eaba:create

create or replace editionable trigger halodb.trg_mir_psr_last_modified before
    insert or update on halodb.mir_psr
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_psr_last_modified enable;

