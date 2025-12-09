-- liquibase formatted sql
-- changeset HALODB:1764329830319 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_hlt_pref_term_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_hlt_pref_term_last_modified.sql:null:9fdd4d87f917afb59eb4da5a1bc92323ed4a69df:create

create or replace editionable trigger halodb.trg_meddra_hlt_pref_term_last_modified before
    insert or update on halodb.meddra_hlt_pref_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_hlt_pref_term_last_modified enable;

