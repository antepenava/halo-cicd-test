-- liquibase formatted sql
-- changeset HALODB:1764329850115 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_nca_ref_fsca_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_nca_ref_fsca_last_modified.sql:null:f082cbd69ade296fa4043b112a8decf24a0d138e:create

create or replace editionable trigger halodb.trg_mir_nca_ref_fsca_last_modified before
    insert or update on halodb.mir_nca_ref_fsca
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_nca_ref_fsca_last_modified enable;

