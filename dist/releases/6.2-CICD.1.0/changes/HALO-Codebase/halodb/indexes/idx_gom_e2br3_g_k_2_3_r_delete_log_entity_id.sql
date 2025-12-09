-- liquibase formatted sql
-- changeset HALODB:1764329124620 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_2_3_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_2_3_r_delete_log_entity_id.sql:null:5b72b8c0a27a0b7b49da5d1299d953c1333eb017:create

create index halodb.idx_gom_e2br3_g_k_2_3_r_delete_log_entity_id on
    halodb.gom_e2br3_g_k_2_3_r_delete_log (
        entity_id
    );

