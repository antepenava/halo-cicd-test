-- liquibase formatted sql
-- changeset HALODB:1764329831755 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_list_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_list_last_modified.sql:null:c3bfd366e74c393a1d860ed48cf9f149fa36632c:create

create or replace editionable trigger halodb.trg_meddra_smq_list_last_modified before
    insert or update on halodb.meddra_smq_list
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_list_last_modified enable;

