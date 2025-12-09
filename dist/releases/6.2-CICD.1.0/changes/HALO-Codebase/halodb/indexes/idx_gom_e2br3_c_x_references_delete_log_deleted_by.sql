-- liquibase formatted sql
-- changeset HALODB:1764329118887 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_x_references_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_x_references_delete_log_deleted_by.sql:null:4fbfc26e61e2a4988bdc2d9fe643480fc2e5c6db:create

create index halodb.idx_gom_e2br3_c_x_references_delete_log_deleted_by on
    halodb.gom_e2br3_c_x_references_delete_log (
        deleted_by
    );

