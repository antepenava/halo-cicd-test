-- liquibase formatted sql
-- changeset HALODB:1764329832644 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_synonym_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_synonym_last_modified.sql:null:f9e83fb7065a1c26d8f1b22c6ef9edb9db8b0b3f:create

create or replace editionable trigger halodb.trg_meddra_synonym_last_modified before
    insert or update on halodb.meddra_synonym
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_synonym_last_modified enable;

