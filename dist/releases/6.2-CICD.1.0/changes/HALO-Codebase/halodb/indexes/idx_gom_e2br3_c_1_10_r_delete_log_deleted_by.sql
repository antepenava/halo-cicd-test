-- liquibase formatted sql
-- changeset HALODB:1764329116118 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_10_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_10_r_delete_log_deleted_by.sql:null:3e4d5ccc78e2aada18984da4fb1c28584932eedf:create

create index halodb.idx_gom_e2br3_c_1_10_r_delete_log_deleted_by on
    halodb.gom_e2br3_c_1_10_r_delete_log (
        deleted_by
    );

