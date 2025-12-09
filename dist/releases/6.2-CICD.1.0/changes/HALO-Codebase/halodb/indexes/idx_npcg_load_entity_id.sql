-- liquibase formatted sql
-- changeset HALODB:1764329248731 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_npcg_load_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_npcg_load_entity_id.sql:null:dcb2664959e77b4bf9c5cf65200bb6772a635939:create

create index halodb.idx_npcg_load_entity_id on
    halodb.npcg_load (
        entity_id
    );

