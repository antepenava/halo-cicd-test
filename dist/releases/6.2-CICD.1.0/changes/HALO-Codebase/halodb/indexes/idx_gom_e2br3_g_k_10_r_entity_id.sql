-- liquibase formatted sql
-- changeset HALODB:1764329124281 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_10_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_10_r_entity_id.sql:null:894919fe0450a330dff9ee2753d184c2cdc0b77a:create

create index halodb.idx_gom_e2br3_g_k_10_r_entity_id on
    halodb.gom_e2br3_g_k_10_r (
        entity_id
    );

