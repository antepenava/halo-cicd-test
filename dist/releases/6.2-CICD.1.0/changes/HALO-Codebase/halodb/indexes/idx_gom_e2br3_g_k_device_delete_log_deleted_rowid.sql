-- liquibase formatted sql
-- changeset HALODB:1764329126663 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_device_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_device_delete_log_deleted_rowid.sql:null:1e7cae438664643cb4b937a32ce5624cbd22ba89:create

create index halodb.idx_gom_e2br3_g_k_device_delete_log_deleted_rowid on
    halodb.gom_e2br3_g_k_device_delete_log (
        deleted_rowid
    );

