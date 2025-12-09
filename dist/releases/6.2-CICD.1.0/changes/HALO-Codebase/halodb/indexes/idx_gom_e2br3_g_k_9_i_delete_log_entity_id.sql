-- liquibase formatted sql
-- changeset HALODB:1764329126007 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_9_i_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_9_i_delete_log_entity_id.sql:null:d1dea34c805d833bad604e86cfc3aba5f5bfaa16:create

create index halodb.idx_gom_e2br3_g_k_9_i_delete_log_entity_id on
    halodb.gom_e2br3_g_k_9_i_delete_log (
        entity_id
    );

