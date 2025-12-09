-- liquibase formatted sql
-- changeset HALODB:1764329123507 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_f_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_f_r_delete_log_deleted_by.sql:null:67b7a5eb8d5f0495f0e3a72b82089090069f07e0:create

create index halodb.idx_gom_e2br3_f_r_delete_log_deleted_by on
    halodb.gom_e2br3_f_r_delete_log (
        deleted_by
    );

