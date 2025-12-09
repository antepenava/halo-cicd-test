-- liquibase formatted sql
-- changeset HALODB:1764329829962 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_hlgt_pref_term_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_hlgt_pref_term_last_modified.sql:null:bbe35b32373549e87e7df6e5b5f16673e8dff4ba:create

create or replace editionable trigger halodb.trg_meddra_hlgt_pref_term_last_modified before
    insert or update on halodb.meddra_hlgt_pref_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_hlgt_pref_term_last_modified enable;

