-- liquibase formatted sql
-- changeset HALODB:1764329832084 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_x_pt_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_x_pt_last_modified.sql:null:dd8be55c01e7f062a5ce5d4f0b524073516ecace:create

create or replace editionable trigger halodb.trg_meddra_smq_x_pt_last_modified before
    insert or update on halodb.meddra_smq_x_pt
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_x_pt_last_modified enable;

