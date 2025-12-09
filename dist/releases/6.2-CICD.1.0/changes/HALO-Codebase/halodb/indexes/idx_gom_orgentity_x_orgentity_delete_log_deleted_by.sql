-- liquibase formatted sql
-- changeset HALODB:1764329134598 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_orgentity_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_orgentity_delete_log_deleted_by.sql:null:b96ebce76f32e29316518080823b08231e1969e4:create

create index halodb.idx_gom_orgentity_x_orgentity_delete_log_deleted_by on
    halodb.gom_orgentity_x_orgentity_delete_log (
        deleted_by
    );

