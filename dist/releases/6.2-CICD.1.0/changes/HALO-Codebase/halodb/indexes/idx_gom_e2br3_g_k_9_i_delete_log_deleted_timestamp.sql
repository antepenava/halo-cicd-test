-- liquibase formatted sql
-- changeset HALODB:1764329125916 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_9_i_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_9_i_delete_log_deleted_timestamp.sql:null:903cb5881f271ccbc380966d6dea6615a3ee393c:create

create index halodb.idx_gom_e2br3_g_k_9_i_delete_log_deleted_timestamp on
    halodb.gom_e2br3_g_k_9_i_delete_log (
        deleted_timestamp
    );

