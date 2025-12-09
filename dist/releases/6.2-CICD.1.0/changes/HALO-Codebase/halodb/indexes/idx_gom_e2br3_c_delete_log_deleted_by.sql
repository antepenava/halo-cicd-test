-- liquibase formatted sql
-- changeset HALODB:1764329118580 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_delete_log_deleted_by.sql:null:08c8b9ca3f2cb7088faffe87824526d8c2a7c265:create

create index halodb.idx_gom_e2br3_c_delete_log_deleted_by on
    halodb.gom_e2br3_c_delete_log (
        deleted_by
    );

