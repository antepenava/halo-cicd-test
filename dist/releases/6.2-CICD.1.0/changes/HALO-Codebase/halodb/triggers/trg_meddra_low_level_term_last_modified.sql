-- liquibase formatted sql
-- changeset HALODB:1764329830670 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_low_level_term_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_low_level_term_last_modified.sql:null:483755e396959588a8cd209256eef8553aff2df5:create

create or replace editionable trigger halodb.trg_meddra_low_level_term_last_modified before
    insert or update on halodb.meddra_low_level_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_low_level_term_last_modified enable;

