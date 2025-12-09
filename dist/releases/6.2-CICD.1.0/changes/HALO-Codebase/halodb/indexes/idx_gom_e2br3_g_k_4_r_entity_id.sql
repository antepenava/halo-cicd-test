-- liquibase formatted sql
-- changeset HALODB:1764329125199 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_4_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_4_r_entity_id.sql:null:3903ddee94a927d961f7905007697639029f13cb:create

create index halodb.idx_gom_e2br3_g_k_4_r_entity_id on
    halodb.gom_e2br3_g_k_4_r (
        entity_id
    );

