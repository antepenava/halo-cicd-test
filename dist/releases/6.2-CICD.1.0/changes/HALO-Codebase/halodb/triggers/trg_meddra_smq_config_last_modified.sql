-- liquibase formatted sql
-- changeset HALODB:1764329831310 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_config_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_config_last_modified.sql:null:a7224197b5fdaea96ee5e1eb8a379eebb198e397:create

create or replace editionable trigger halodb.trg_meddra_smq_config_last_modified before
    insert or update on halodb.meddra_smq_config
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_smq_config_last_modified enable;

