-- liquibase formatted sql
-- changeset HALODB:1764329145878 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_usergroups_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_usergroups_delete_log_deleted_by.sql:null:019d5e166053fb1c563f5e2df27de3d2b3a9cfde:create

create index halodb.idx_gom_usergroups_delete_log_deleted_by on
    halodb.gom_usergroups_delete_log (
        deleted_by
    );

