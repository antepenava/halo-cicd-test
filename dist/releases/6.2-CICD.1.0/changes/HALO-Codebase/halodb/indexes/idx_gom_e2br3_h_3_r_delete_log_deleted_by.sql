-- liquibase formatted sql
-- changeset HALODB:1764329127206 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_3_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_3_r_delete_log_deleted_by.sql:null:f98834f85b0ea0e09a3734a19c400a97ca7a5463:create

create index halodb.idx_gom_e2br3_h_3_r_delete_log_deleted_by on
    halodb.gom_e2br3_h_3_r_delete_log (
        deleted_by
    );

