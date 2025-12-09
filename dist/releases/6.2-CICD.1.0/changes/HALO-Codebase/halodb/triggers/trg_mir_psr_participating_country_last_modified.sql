-- liquibase formatted sql
-- changeset HALODB:1764329854275 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_psr_participating_country_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_psr_participating_country_last_modified.sql:null:dfa0ed1b123474226ef14d19b67be1d1bf6cef4d:create

create or replace editionable trigger halodb.trg_mir_psr_participating_country_last_modified before
    insert or update on halodb.mir_psr_participating_country
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_psr_participating_country_last_modified enable;

