-- liquibase formatted sql
-- changeset HALODB:1764329832470 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_soc_term_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_soc_term_last_modified.sql:null:eb49557723d30966b71d92346191eacacc3a9c01:create

create or replace editionable trigger halodb.trg_meddra_soc_term_last_modified before
    insert or update on halodb.meddra_soc_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_soc_term_last_modified enable;

