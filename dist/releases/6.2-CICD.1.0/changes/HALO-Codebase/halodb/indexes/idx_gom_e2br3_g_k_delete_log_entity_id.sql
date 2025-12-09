-- liquibase formatted sql
-- changeset HALODB:1764329126477 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_delete_log_entity_id.sql:null:98b691c949bf31a69d47240f9324ba1e73e8717b:create

create index halodb.idx_gom_e2br3_g_k_delete_log_entity_id on
    halodb.gom_e2br3_g_k_delete_log (
        entity_id
    );

