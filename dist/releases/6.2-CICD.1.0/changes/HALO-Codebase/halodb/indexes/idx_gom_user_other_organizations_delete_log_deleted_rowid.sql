-- liquibase formatted sql
-- changeset HALODB:1764329145000 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_other_organizations_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_other_organizations_delete_log_deleted_rowid.sql:null:2709fa20e5ed8da80d3a88fc7dd6b1748c71d344:create

create index halodb.idx_gom_user_other_organizations_delete_log_deleted_rowid on
    halodb.gom_user_other_organizations_delete_log (
        deleted_rowid
    );

