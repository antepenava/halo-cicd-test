-- liquibase formatted sql
-- changeset HALODB:1764329248673 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_npcg_formulations_load_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_npcg_formulations_load_entity_id.sql:null:4c05124e3c3519a3040bb14ef3a0eaeeb7d3f274:create

create index halodb.idx_npcg_formulations_load_entity_id on
    halodb.npcg_formulations_load (
        entity_id
    );

