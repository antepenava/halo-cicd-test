-- liquibase formatted sql
-- changeset HALODB:1764329144927 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_user_other_organizations_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_user_other_organizations_delete_log_deleted_by.sql:null:d4f263248c07782295d7b154c6c1d8c0cd01c04c:create

create index halodb.idx_gom_user_other_organizations_delete_log_deleted_by on
    halodb.gom_user_other_organizations_delete_log (
        deleted_by
    );

