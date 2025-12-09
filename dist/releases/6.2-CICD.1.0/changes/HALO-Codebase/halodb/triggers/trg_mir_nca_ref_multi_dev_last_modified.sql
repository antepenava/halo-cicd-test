-- liquibase formatted sql
-- changeset HALODB:1764329850474 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_nca_ref_multi_dev_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_nca_ref_multi_dev_last_modified.sql:null:5db3918d83972973409416ce61b694cc2630aa57:create

create or replace editionable trigger halodb.trg_mir_nca_ref_multi_dev_last_modified before
    insert or update on halodb.mir_nca_ref_multi_dev
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_nca_ref_multi_dev_last_modified enable;

