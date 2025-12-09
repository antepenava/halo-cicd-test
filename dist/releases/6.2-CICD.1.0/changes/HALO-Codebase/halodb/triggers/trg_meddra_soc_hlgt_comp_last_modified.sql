-- liquibase formatted sql
-- changeset HALODB:1764329832282 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_soc_hlgt_comp_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_soc_hlgt_comp_last_modified.sql:null:d6d7e5d49827135e4ab8c189f9e50cc8924366a7:create

create or replace editionable trigger halodb.trg_meddra_soc_hlgt_comp_last_modified before
    insert or update on halodb.meddra_soc_hlgt_comp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_meddra_soc_hlgt_comp_last_modified enable;

