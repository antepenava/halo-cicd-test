-- liquibase formatted sql
-- changeset HALODB:1764329143170 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_study_delete_log_deleted_rowid.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_study_delete_log_deleted_rowid.sql:null:86c94480b870917008137f7f10d9d2c46d3bffb5:create

create index halodb.idx_gom_study_delete_log_deleted_rowid on
    halodb.gom_study_delete_log (
        deleted_rowid
    );

