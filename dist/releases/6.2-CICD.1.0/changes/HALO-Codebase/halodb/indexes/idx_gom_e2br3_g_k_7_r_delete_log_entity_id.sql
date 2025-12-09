-- liquibase formatted sql
-- changeset HALODB:1764329125531 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_7_r_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_7_r_delete_log_entity_id.sql:null:3007976ca13938d3dd26f4f19da5cf685c462108:create

create index halodb.idx_gom_e2br3_g_k_7_r_delete_log_entity_id on
    halodb.gom_e2br3_g_k_7_r_delete_log (
        entity_id
    );

