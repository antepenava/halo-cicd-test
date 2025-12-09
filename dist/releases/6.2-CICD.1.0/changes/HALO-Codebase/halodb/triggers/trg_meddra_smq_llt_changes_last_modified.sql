-- liquibase formatted sql
-- changeset HALODB:1764329831835 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_llt_changes_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_llt_changes_last_modified.sql:null:6a0afabf4fb97411580b13504ea4b9a1ae414db8:create

create or replace editionable trigger halodb.trg_meddra_smq_llt_changes_last_modified before
    insert or update on halodb.meddra_smq_llt_changes
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_llt_changes_last_modified enable;

