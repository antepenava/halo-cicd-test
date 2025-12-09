-- liquibase formatted sql
-- changeset HALODB:1764329166871 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_idap_master_extract_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_idap_master_extract_entity_id.sql:null:7f0e6280d79aa5b68876530f3d481bf9a7b2350f:create

create index halodb.idx_idap_master_extract_entity_id on
    halodb.idap_master_extract (
        entity_id
    );

