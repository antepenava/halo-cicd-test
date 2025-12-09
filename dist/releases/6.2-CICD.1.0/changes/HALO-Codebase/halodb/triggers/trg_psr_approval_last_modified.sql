-- liquibase formatted sql
-- changeset HALODB:1764329878321 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_psr_approval_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_psr_approval_last_modified.sql:null:63a5998f1d2f956d3d491c04d254cb6f2949e6bf:create

create or replace editionable trigger halodb.trg_psr_approval_last_modified before
    insert or update on halodb.psr_approval
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_psr_approval_last_modified enable;

