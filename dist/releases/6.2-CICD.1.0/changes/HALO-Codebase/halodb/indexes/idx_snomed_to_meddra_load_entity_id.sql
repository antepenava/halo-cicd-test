-- liquibase formatted sql
-- changeset HALODB:1764329251615 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_snomed_to_meddra_load_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_snomed_to_meddra_load_entity_id.sql:null:6e97fa9a9c15abfa5f362f3202a7a753bed2063e:create

create index halodb.idx_snomed_to_meddra_load_entity_id on
    halodb.snomed_to_meddra_load (
        entity_id
    );

