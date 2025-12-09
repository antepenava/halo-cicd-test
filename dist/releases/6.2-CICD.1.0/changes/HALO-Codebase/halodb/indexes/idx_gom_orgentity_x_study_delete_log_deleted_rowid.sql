-- liquibase formatted sql
-- changeset HALODB:1764329135066 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentity_x_study_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentity_x_study_delete_log_deleted_rowid.sql:null:a4ea100b6271d4611a7ce67e17458bfb1c371d63:create

create index halodb.idx_gom_orgentity_x_study_delete_log_deleted_rowid on
    halodb.gom_orgentity_x_study_delete_log (
        deleted_rowid
    );

