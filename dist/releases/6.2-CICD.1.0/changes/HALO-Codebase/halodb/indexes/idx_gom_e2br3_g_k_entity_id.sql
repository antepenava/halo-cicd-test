-- liquibase formatted sql
-- changeset HALODB:1764329126995 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_entity_id.sql:null:417bada1da28e210fb66cf8f7d7e02058f68e2eb:create

create index halodb.idx_gom_e2br3_g_k_entity_id on
    halodb.gom_e2br3_g_k (
        entity_id
    );

