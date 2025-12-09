-- liquibase formatted sql
-- changeset HALODB:1764329831910 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_pt_changes_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_pt_changes_last_modified.sql:null:f61162dc7eb01e347d19387dbd81daa46bb6edc2:create

create or replace editionable trigger halodb.trg_meddra_smq_pt_changes_last_modified before
    insert or update on halodb.meddra_smq_pt_changes
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_pt_changes_last_modified enable;

