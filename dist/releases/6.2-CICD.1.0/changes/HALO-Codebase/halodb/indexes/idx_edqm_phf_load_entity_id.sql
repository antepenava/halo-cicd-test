-- liquibase formatted sql
-- changeset HALODB:1764329104090 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_edqm_phf_load_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_edqm_phf_load_entity_id.sql:null:673431077ca2a06c8232a5579edd3d4b1eb6d05a:create

create index halodb.idx_edqm_phf_load_entity_id on
    halodb.edqm_phf_load (
        entity_id
    );

