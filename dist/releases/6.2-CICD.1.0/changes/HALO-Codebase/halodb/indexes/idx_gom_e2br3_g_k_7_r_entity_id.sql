-- liquibase formatted sql
-- changeset HALODB:1764329125662 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_7_r_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_7_r_entity_id.sql:null:d74343240a44c08eb21adeb1404c297571002cd7:create

create index halodb.idx_gom_e2br3_g_k_7_r_entity_id on
    halodb.gom_e2br3_g_k_7_r (
        entity_id
    );

