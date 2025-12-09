-- liquibase formatted sql
-- changeset HALODB:1764329143232 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_study_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_study_delete_log_deleted_timestamp.sql:null:86628e53952b9fe7e69097c78329e463da8e4b70:create

create index halodb.idx_gom_study_delete_log_deleted_timestamp on
    halodb.gom_study_delete_log (
        deleted_timestamp
    );

