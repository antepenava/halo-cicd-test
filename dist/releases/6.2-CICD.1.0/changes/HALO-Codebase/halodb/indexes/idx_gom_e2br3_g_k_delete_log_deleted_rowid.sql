-- liquibase formatted sql
-- changeset HALODB:1764329126355 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_delete_log_deleted_rowid.sql:null:b24d514f37b8d96d4f7eb050a32369fc41d703ad:create

create index halodb.idx_gom_e2br3_g_k_delete_log_deleted_rowid on
    halodb.gom_e2br3_g_k_delete_log (
        deleted_rowid
    );

