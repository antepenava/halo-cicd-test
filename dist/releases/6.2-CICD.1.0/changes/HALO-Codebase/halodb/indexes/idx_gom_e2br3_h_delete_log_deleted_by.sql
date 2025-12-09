-- liquibase formatted sql
-- changeset HALODB:1764329128114 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_delete_log_deleted_by.sql:null:3bd07bb86c73aad1047142c96a8ef9c56572eb8b:create

create index halodb.idx_gom_e2br3_h_delete_log_deleted_by on
    halodb.gom_e2br3_h_delete_log (
        deleted_by
    );

