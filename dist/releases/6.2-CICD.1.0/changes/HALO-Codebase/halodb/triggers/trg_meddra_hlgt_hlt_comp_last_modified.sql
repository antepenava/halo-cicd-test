-- liquibase formatted sql
-- changeset HALODB:1764329829777 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_hlgt_hlt_comp_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_hlgt_hlt_comp_last_modified.sql:null:4a9a63924a94f4663c86f5adff938ad255968c39:create

create or replace editionable trigger halodb.trg_meddra_hlgt_hlt_comp_last_modified before
    insert or update on halodb.meddra_hlgt_hlt_comp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_hlgt_hlt_comp_last_modified enable;

