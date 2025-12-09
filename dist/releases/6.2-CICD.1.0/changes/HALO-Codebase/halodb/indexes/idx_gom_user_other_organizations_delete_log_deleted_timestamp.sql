-- liquibase formatted sql
-- changeset HALODB:1764329145061 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_other_organizations_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_other_organizations_delete_log_deleted_timestamp.sql:null:49baed43f2393e33d0ec27a60dfc064452c33dd3:create

create index halodb.idx_gom_user_other_organizations_delete_log_deleted_timestamp on
    halodb.gom_user_other_organizations_delete_log (
        deleted_timestamp
    );

