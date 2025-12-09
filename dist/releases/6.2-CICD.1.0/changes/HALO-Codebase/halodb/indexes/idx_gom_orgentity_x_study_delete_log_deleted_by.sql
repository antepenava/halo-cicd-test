-- liquibase formatted sql
-- changeset HALODB:1764329135011 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_study_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_study_delete_log_deleted_by.sql:null:223c8410626f0f5ddbba12c936e6dcaf4ec32e17:create

create index halodb.idx_gom_orgentity_x_study_delete_log_deleted_by on
    halodb.gom_orgentity_x_study_delete_log (
        deleted_by
    );

