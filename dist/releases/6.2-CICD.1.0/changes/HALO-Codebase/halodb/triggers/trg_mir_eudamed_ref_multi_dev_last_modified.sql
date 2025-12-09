-- liquibase formatted sql
-- changeset HALODB:1764329845482 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_eudamed_ref_multi_dev_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_eudamed_ref_multi_dev_last_modified.sql:null:91c4276e47772f41c7de88c8f80a4eab8abd6a59:create

create or replace editionable trigger halodb.trg_mir_eudamed_ref_multi_dev_last_modified before
    insert or update on halodb.mir_eudamed_ref_multi_dev
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_eudamed_ref_multi_dev_last_modified enable;

