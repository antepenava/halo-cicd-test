-- liquibase formatted sql
-- changeset HALODB:1764329830842 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_pref_term_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_pref_term_last_modified.sql:null:f5ef6fce5fd8cf0646b2b7db7b5ec3408d4520ee:create

create or replace editionable trigger halodb.trg_meddra_pref_term_last_modified before
    insert or update on halodb.meddra_pref_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_pref_term_last_modified enable;

