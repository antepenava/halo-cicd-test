-- liquibase formatted sql
-- changeset HALODB:1764329106477 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_term_load_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_term_load_entity_id.sql:null:dae779e386e9717172e3629ee55f95a71268fa34:create

create index halodb.idx_gmdn_term_load_entity_id on
    halodb.gmdn_term_load (
        entity_id
    );

