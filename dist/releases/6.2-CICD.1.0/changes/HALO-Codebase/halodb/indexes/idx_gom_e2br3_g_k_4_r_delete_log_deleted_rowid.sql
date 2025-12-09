-- liquibase formatted sql
-- changeset HALODB:1764329124947 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_4_r_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_4_r_delete_log_deleted_rowid.sql:null:67362a10c197d7adbd2865b2ef93031728b6d316:create

create index halodb.idx_gom_e2br3_g_k_4_r_delete_log_deleted_rowid on
    halodb.gom_e2br3_g_k_4_r_delete_log (
        deleted_rowid
    );

